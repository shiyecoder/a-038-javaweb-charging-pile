<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<jsp:include page="common/header.jsp">
    <jsp:param name="pageTitle" value="个人中心"/>
</jsp:include>
<jsp:include page="common/sidebar.jsp">
    <jsp:param name="pageTitle" value="个人中心"/>
    <jsp:param name="currentMenu" value="/personal"/>
</jsp:include>

<div class="content-card">
    <!-- Bootstrap Tabs -->
    <ul class="nav nav-tabs mb-4" id="personalTabs" role="tablist">
        <li class="nav-item" role="presentation">
            <button class="nav-link active" id="profile-tab" data-bs-toggle="tab" data-bs-target="#profilePane" type="button" role="tab">基本信息</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="password-tab" data-bs-toggle="tab" data-bs-target="#passwordPane" type="button" role="tab">修改密码</button>
        </li>
        <li class="nav-item" role="presentation">
            <button class="nav-link" id="account-tab" data-bs-toggle="tab" data-bs-target="#accountPane" type="button" role="tab">账号信息</button>
        </li>
    </ul>

    <div class="tab-content" id="personalTabContent">
        <!-- Tab 1: Basic Info -->
        <div class="tab-pane fade show active" id="profilePane" role="tabpanel">
            <div class="row">
                <div class="col-md-8">
                    <!-- Avatar -->
                    <div class="mb-4 d-flex align-items-center gap-3">
                        <div id="avatarPreview" style="width:100px;height:100px;border-radius:50%;overflow:hidden;border:2px solid #dee2e6;display:flex;align-items:center;justify-content:center;background:#f8f9fa;font-size:36px;color:#6c757d;cursor:pointer;" onclick="$('#avatarFile').click();">
                            <i class="bi bi-person"></i>
                        </div>
                        <div>
                            <button type="button" class="btn btn-outline-primary btn-sm" onclick="$('#avatarFile').click();">
                                <i class="bi bi-upload me-1"></i>更换头像
                            </button>
                            <input type="file" id="avatarFile" accept="image/*" style="display:none;" onchange="uploadAvatar()">
                            <div class="text-muted mt-1" style="font-size:12px;">支持 JPG、PNG 格式</div>
                        </div>
                    </div>

                    <!-- Profile Form -->
                    <form id="profileForm">
                        <div class="mb-3">
                            <label class="form-label">用户名</label>
                            <input type="text" class="form-control" id="profileUsername" readonly style="background:#f8f9fa;">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">真实姓名</label>
                            <input type="text" class="form-control" id="profileRealName">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">手机号</label>
                            <input type="text" class="form-control" id="profilePhone">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">邮箱</label>
                            <input type="email" class="form-control" id="profileEmail">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">性别</label>
                            <div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="profileGender" id="genderMale" value="1">
                                    <label class="form-check-label" for="genderMale">男</label>
                                </div>
                                <div class="form-check form-check-inline">
                                    <input class="form-check-input" type="radio" name="profileGender" id="genderFemale" value="0">
                                    <label class="form-check-label" for="genderFemale">女</label>
                                </div>
                            </div>
                        </div>
                        <button type="button" class="btn btn-primary" onclick="saveProfile()">
                            <i class="bi bi-check-lg me-1"></i>保存修改
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Tab 2: Change Password -->
        <div class="tab-pane fade" id="passwordPane" role="tabpanel">
            <div class="row">
                <div class="col-md-6">
                    <form id="passwordForm">
                        <div class="mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 原密码</label>
                            <input type="password" class="form-control" id="oldPassword" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 新密码</label>
                            <input type="password" class="form-control" id="newPassword" required minlength="3">
                            <div class="form-text">密码长度不少于3位</div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label"><span class="text-danger">*</span> 确认密码</label>
                            <input type="password" class="form-control" id="confirmPassword" required>
                        </div>
                        <button type="button" class="btn btn-primary" onclick="changePassword()">
                            <i class="bi bi-check-lg me-1"></i>修改密码
                        </button>
                    </form>
                </div>
            </div>
        </div>

        <!-- Tab 3: Account Info -->
        <div class="tab-pane fade" id="accountPane" role="tabpanel">
            <div class="row">
                <div class="col-md-8">
                    <dl class="row mb-0">
                        <dt class="col-sm-3 text-muted">用户名</dt>
                        <dd class="col-sm-9" id="accountUsername">-</dd>

                        <dt class="col-sm-3 text-muted">真实姓名</dt>
                        <dd class="col-sm-9" id="accountRealName">-</dd>

                        <dt class="col-sm-3 text-muted">角色</dt>
                        <dd class="col-sm-9" id="accountRoles">-</dd>

                        <dt class="col-sm-3 text-muted">创建时间</dt>
                        <dd class="col-sm-9" id="accountCreateTime">-</dd>

                        <dt class="col-sm-3 text-muted">账号状态</dt>
                        <dd class="col-sm-9" id="accountStatus">-</dd>
                    </dl>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="common/footer.jsp"/>
<script>
function pad(n) { return n < 10 ? '0' + n : n; }
function formatDate(d) {
    if (!d) return '';
    var dt = new Date(d);
    return dt.getFullYear() + '-' + pad(dt.getMonth() + 1) + '-' + pad(dt.getDate()) + ' ' +
           pad(dt.getHours()) + ':' + pad(dt.getMinutes()) + ':' + pad(dt.getSeconds());
}

function loadUserInfo() {
    $.ajax({
        url: ctx + '/personal/info',
        type: 'GET',
        success: function(res) {
            if (res.code !== 200) { alert(res.msg || '获取用户信息失败'); return; }
            var user = res.data;

            // Profile tab
            $('#profileUsername').val(user.username || '');
            $('#profileRealName').val(user.realName || '');
            $('#profilePhone').val(user.phone || '');
            $('#profileEmail').val(user.email || '');
            if (user.gender === 1) {
                $('#genderMale').prop('checked', true);
            } else if (user.gender === 0) {
                $('#genderFemale').prop('checked', true);
            }

            // Avatar
            if (user.avatar) {
                $('#avatarPreview').html('<img src="' + ctx + user.avatar + '" style="width:100%;height:100%;object-fit:cover;">');
            }

            // Account tab
            $('#accountUsername').text(user.username || '-');
            $('#accountRealName').text(user.realName || '-');
            if (user.roles && user.roles.length > 0) {
                var roleNames = [];
                for (var i = 0; i < user.roles.length; i++) {
                    roleNames.push('<span class="badge bg-primary me-1">' + user.roles[i].roleName + '</span>');
                }
                $('#accountRoles').html(roleNames.join(''));
            } else {
                $('#accountRoles').text('-');
            }
            $('#accountCreateTime').text(formatDate(user.createTime));
            $('#accountStatus').html(user.status === 1
                ? '<span class="badge bg-success">正常</span>'
                : '<span class="badge bg-danger">禁用</span>');
        },
        error: function() { alert('请求失败，请检查网络'); }
    });
}

function saveProfile() {
    var data = {
        realName: $('#profileRealName').val().trim(),
        phone: $('#profilePhone').val().trim(),
        email: $('#profileEmail').val().trim(),
        gender: $('input[name="profileGender"]:checked').val() != null ? parseInt($('input[name="profileGender"]:checked').val()) : null
    };

    $.ajax({
        url: ctx + '/personal/updateProfile',
        type: 'PUT',
        contentType: 'application/json',
        data: JSON.stringify(data),
        success: function(res) {
            if (res.code === 200) {
                alert('保存成功');
                loadUserInfo();
            } else {
                alert(res.msg || '保存失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function changePassword() {
    var oldPwd = $('#oldPassword').val();
    var newPwd = $('#newPassword').val();
    var confirmPwd = $('#confirmPassword').val();

    if (!oldPwd) { alert('请输入原密码'); return; }
    if (!newPwd) { alert('请输入新密码'); return; }
    if (newPwd.length < 3) { alert('新密码长度不能少于3位'); return; }
    if (newPwd !== confirmPwd) { alert('两次输入的密码不一致'); return; }

    $.ajax({
        url: ctx + '/personal/changePassword',
        type: 'PUT',
        contentType: 'application/json',
        data: JSON.stringify({ oldPassword: oldPwd, newPassword: newPwd }),
        success: function(res) {
            if (res.code === 200) {
                alert('密码修改成功');
                $('#passwordForm')[0].reset();
            } else {
                alert(res.msg || '密码修改失败');
            }
        },
        error: function() { alert('请求失败'); }
    });
}

function uploadAvatar() {
    var fileInput = document.getElementById('avatarFile');
    if (!fileInput.files || fileInput.files.length === 0) return;

    var formData = new FormData();
    formData.append('file', fileInput.files[0]);

    $.ajax({
        url: ctx + '/personal/uploadAvatar',
        type: 'POST',
        data: formData,
        processData: false,
        contentType: false,
        success: function(res) {
            if (res.code === 200) {
                var avatarPath = res.data;
                $('#avatarPreview').html('<img src="' + ctx + avatarPath + '" style="width:100%;height:100%;object-fit:cover;">');
                alert('头像上传成功');
            } else {
                alert(res.msg || '上传失败');
            }
        },
        error: function() { alert('上传失败'); }
    });

    fileInput.value = '';
}

$(function() {
    loadUserInfo();
});
</script>
</body>
</html>
