package com.charging.service.impl;

import com.charging.common.PageResult;
import com.charging.entity.Member;
import com.charging.mapper.MemberMapper;
import com.charging.service.MemberService;
import com.github.pagehelper.PageHelper;
import com.github.pagehelper.PageInfo;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;

@Service
public class MemberServiceImpl implements MemberService {

    @Autowired
    private MemberMapper memberMapper;

    @Override
    public PageResult<Member> list(Map<String, Object> params, int pageNum, int pageSize) {
        PageHelper.startPage(pageNum, pageSize);
        List<Member> result = memberMapper.list(params);
        PageInfo<Member> info = new PageInfo<>(result);
        return new PageResult<>(info.getTotal(), info.getList(), pageNum, pageSize);
    }

    @Override
    public Member getById(Long id) {
        return memberMapper.getById(id);
    }

    @Override
    public int insert(Member member) {
        return memberMapper.insert(member);
    }

    @Override
    public int update(Member member) {
        return memberMapper.update(member);
    }

    @Override
    public int deleteById(Long id) {
        return memberMapper.deleteById(id);
    }

    @Override
    public int deleteByIds(List<Long> ids) {
        return memberMapper.deleteByIds(ids);
    }
}
