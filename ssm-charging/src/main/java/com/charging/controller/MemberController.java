package com.charging.controller;

import com.charging.common.PageResult;
import com.charging.common.Result;
import com.charging.entity.Member;
import com.charging.service.MemberService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/member")
public class MemberController {

    @Autowired
    private MemberService memberService;

    @GetMapping({"", "/list"})
    public String page() {
        return "member/list";
    }

    @GetMapping("/data")
    @ResponseBody
    public Result<PageResult<Member>> list(@RequestParam(defaultValue = "1") int pageNum,
                                           @RequestParam(defaultValue = "10") int pageSize,
                                           @RequestParam(required = false) String memberName,
                                           @RequestParam(required = false) String phone,
                                           @RequestParam(required = false) Integer memberLevel,
                                           @RequestParam(required = false) Integer status) {
        Map<String, Object> params = new HashMap<>();
        if (memberName != null && !memberName.trim().isEmpty()) {
            params.put("memberName", memberName);
        }
        if (phone != null && !phone.trim().isEmpty()) {
            params.put("phone", phone);
        }
        if (memberLevel != null) {
            params.put("memberLevel", memberLevel);
        }
        if (status != null) {
            params.put("status", status);
        }
        PageResult<Member> data = memberService.list(params, pageNum, pageSize);
        return Result.success(data);
    }

    @GetMapping("/{id:\\d+}")
    @ResponseBody
    public Result<Member> getById(@PathVariable Long id) {
        Member data = memberService.getById(id);
        return Result.success(data);
    }

    @PostMapping("/add")
    @ResponseBody
    public Result<?> add(@RequestBody Member member) {
        memberService.insert(member);
        return Result.success();
    }

    @PutMapping("/update")
    @ResponseBody
    public Result<?> update(@RequestBody Member member) {
        memberService.update(member);
        return Result.success();
    }

    @DeleteMapping("/{id:\\d+}")
    @ResponseBody
    public Result<?> delete(@PathVariable Long id) {
        memberService.deleteById(id);
        return Result.success();
    }

    @DeleteMapping("/batch")
    @ResponseBody
    public Result<?> batchDelete(@RequestBody List<Long> ids) {
        memberService.deleteByIds(ids);
        return Result.success();
    }
}
