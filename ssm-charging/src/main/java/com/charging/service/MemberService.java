package com.charging.service;

import com.charging.common.PageResult;
import com.charging.entity.Member;

import java.util.List;
import java.util.Map;

public interface MemberService {

    PageResult<Member> list(Map<String, Object> params, int pageNum, int pageSize);

    Member getById(Long id);

    int insert(Member member);

    int update(Member member);

    int deleteById(Long id);

    int deleteByIds(List<Long> ids);
}
