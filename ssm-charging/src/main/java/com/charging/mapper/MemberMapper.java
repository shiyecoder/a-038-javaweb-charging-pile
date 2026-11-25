package com.charging.mapper;

import com.charging.entity.Member;
import org.apache.ibatis.annotations.Mapper;
import org.apache.ibatis.annotations.Param;

import java.util.List;
import java.util.Map;

@Mapper
public interface MemberMapper {

    List<Member> list(Map<String, Object> params);

    Member getById(Long id);

    int insert(Member member);

    int update(Member member);

    int deleteById(Long id);

    int deleteByIds(@Param("ids") List<Long> ids);

    List<Map<String, Object>> countByLevel();
}
