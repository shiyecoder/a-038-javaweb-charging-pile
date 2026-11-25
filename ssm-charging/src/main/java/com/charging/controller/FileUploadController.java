package com.charging.controller;

import com.charging.common.Result;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpServletRequest;
import java.io.File;
import java.io.IOException;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.UUID;

@Controller
public class FileUploadController {

    /** 只允许图片，避免把脚本、压缩包传进可访问目录 */
    private static final List<String> ALLOWED_EXT = Arrays.asList(".jpg", ".jpeg", ".png", ".gif", ".webp", ".bmp");
    private static final long MAX_SIZE = 5 * 1024 * 1024L;

    @PostMapping("/upload")
    @ResponseBody
    public Result<String> upload(MultipartFile file, HttpServletRequest request) {
        if (file == null || file.isEmpty()) {
            return Result.error("请选择要上传的文件");
        }
        if (file.getSize() > MAX_SIZE) {
            return Result.error("图片不能超过 5MB");
        }

        String originalName = file.getOriginalFilename();
        String ext = "";
        if (originalName != null && originalName.contains(".")) {
            ext = originalName.substring(originalName.lastIndexOf(".")).toLowerCase(Locale.ROOT);
        }
        if (!ALLOWED_EXT.contains(ext)) {
            return Result.error("仅支持 jpg、jpeg、png、gif、webp、bmp 格式的图片");
        }
        String newName = UUID.randomUUID().toString().replace("-", "") + ext;

        // 解压部署时文件直接落在 webapp/uploads 下，由 spring-mvc 的 /uploads/** 静态映射对外提供；
        // war 未解压时 getRealPath 返回 null，退回到用户目录，避免空指针。
        String uploadDir = request.getServletContext().getRealPath("/uploads/");
        if (uploadDir == null) {
            uploadDir = new File(System.getProperty("user.home"),
                    "ssm-charging/uploads").getAbsolutePath() + File.separator;
        }
        File dir = new File(uploadDir);
        if (!dir.exists() && !dir.mkdirs()) {
            return Result.error("上传目录创建失败：" + dir.getAbsolutePath());
        }

        try {
            file.transferTo(new File(dir, newName));
        } catch (IOException e) {
            return Result.error("文件上传失败: " + e.getMessage());
        }

        String webPath = "/uploads/" + newName;
        return Result.success("上传成功", webPath);
    }
}
