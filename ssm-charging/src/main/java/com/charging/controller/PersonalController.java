package com.charging.controller;

import com.charging.common.Result;
import com.charging.dto.ChangePasswordDTO;
import com.charging.entity.SysUser;
import com.charging.service.SysUserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.util.UUID;

@Controller
@RequestMapping("/personal")
public class PersonalController {

    @Autowired
    private SysUserService sysUserService;

    @GetMapping("")
    public String page() {
        return "personal";
    }

    @GetMapping("/info")
    @ResponseBody
    public Result<SysUser> getInfo(HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        SysUser user = sysUserService.getById(loginUser.getId());
        user.setPassword(null);
        return Result.success(user);
    }

    @PutMapping("/updateProfile")
    @ResponseBody
    public Result<?> updateProfile(@RequestBody SysUser user, HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        user.setId(loginUser.getId());
        sysUserService.updateProfile(user);
        SysUser updated = sysUserService.getById(loginUser.getId());
        updated.setPassword(null);
        session.setAttribute("loginUser", updated);
        return Result.success();
    }

    @PutMapping("/changePassword")
    @ResponseBody
    public Result<?> changePassword(@RequestBody ChangePasswordDTO dto, HttpSession session) {
        SysUser loginUser = (SysUser) session.getAttribute("loginUser");
        int result = sysUserService.changePassword(loginUser.getId(), dto);
        if (result == -1 || result == -2) {
            return Result.error("原密码错误");
        }
        return Result.success();
    }

    @PostMapping("/uploadAvatar")
    @ResponseBody
    public Result<String> uploadAvatar(@RequestParam("file") MultipartFile file, HttpSession session) {
        if (file.isEmpty()) {
            return Result.error("请选择文件");
        }
        try {
            String uploadDir = session.getServletContext().getRealPath("/uploads/");
            File dir = new File(uploadDir);
            if (!dir.exists()) {
                dir.mkdirs();
            }

            String originalFilename = file.getOriginalFilename();
            String ext = "";
            if (originalFilename != null && originalFilename.contains(".")) {
                ext = originalFilename.substring(originalFilename.lastIndexOf("."));
            }
            String newFilename = UUID.randomUUID().toString().replace("-", "") + ext;

            File dest = new File(dir, newFilename);
            file.transferTo(dest);

            String avatarPath = "/uploads/" + newFilename;
            SysUser loginUser = (SysUser) session.getAttribute("loginUser");
            sysUserService.uploadAvatar(loginUser.getId(), avatarPath);

            loginUser.setAvatar(avatarPath);
            session.setAttribute("loginUser", loginUser);

            return Result.success(avatarPath);
        } catch (IOException e) {
            return Result.error("文件上传失败");
        }
    }
}
