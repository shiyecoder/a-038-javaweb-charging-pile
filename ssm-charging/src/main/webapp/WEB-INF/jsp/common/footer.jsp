<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
    </div><!-- end app-main -->

    <!-- Footer -->
    <div class="layout-footer">Copyright &copy; 2025 电车充电桩管理系统</div>
</div><!-- end main-wrapper -->
</div><!-- end layout-container -->

<script src="https://cdn.jsdelivr.net/npm/jquery@3.7.0/dist/jquery.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
var ctx = '${ctx}';

function toggleSidebar() {
    var sb = document.getElementById('sidebarContainer');
    var mw = document.getElementById('mainWrapper');
    sb.classList.toggle('collapsed');
    mw.classList.toggle('sidebar-collapsed');
    var collapsed = sb.classList.contains('collapsed');
    sb.querySelector('.logo-title').style.display = collapsed ? 'none' : '';
    sb.querySelector('.logo-icon-only').style.display = collapsed ? '' : 'none';
}

function toggleSubMenu(el) {
    var body = el.nextElementSibling;
    var arrow = el.querySelector('.arrow');
    if (body.style.maxHeight && body.style.maxHeight !== '0px') {
        body.style.maxHeight = '0';
        arrow.classList.remove('open');
    } else {
        body.style.maxHeight = body.scrollHeight + 'px';
        arrow.classList.add('open');
    }
}

// Auto-expand active sub-menu on page load
$(function() {
    $('.sub-menu-body').each(function() {
        if ($(this).find('.menu-item.active').length > 0) {
            this.style.maxHeight = this.scrollHeight + 'px';
            $(this).prev('.sub-menu-title').find('.arrow').addClass('open');
        }
    });
});

// Global AJAX setup for session timeout
$.ajaxSetup({
    complete: function(xhr) {
        if (xhr.status === 401 || (xhr.responseJSON && xhr.responseJSON.code === 401)) {
            alert('登录已过期，请重新登录');
            window.location.href = ctx + '/login';
        }
    }
});

/* ---------- 图片展示与上传（列表缩略图、详情预览、表单上传统一走这里） ---------- */
function imgUrl(path) {
    if (!path) return '';
    if (path.indexOf('http://') === 0 || path.indexOf('https://') === 0) return path;
    if (path.charAt(0) !== '/') path = '/' + path;
    return ctx + path;
}

function imgCell(path, w, h) {
    var ww = w || 56, hh = h || 40;
    if (!path) return '<span class="text-muted small">未上传</span>';
    return '<img src="' + imgUrl(path) + '" data-img="' + path + '" class="row-thumb" ' +
           'style="width:' + ww + 'px;height:' + hh + 'px;object-fit:cover;border-radius:4px;border:1px solid #dee2e6;cursor:zoom-in;" ' +
           'onclick="previewImage(this.getAttribute(\'data-img\'))">';
}

function previewImage(path) {
    if (!path) return;
    $('#globalImagePreview .modal-body').html(
        '<img src="' + imgUrl(path) + '" style="max-width:100%;max-height:70vh;display:block;margin:0 auto;">');
    new bootstrap.Modal(document.getElementById('globalImagePreview')).show();
}

// 表单内图片选择：上传成功后回填隐藏域并刷新预览
function pickImage(fileInput, hiddenId, previewId) {
    if (!fileInput.files || fileInput.files.length === 0) return;
    var fd = new FormData();
    fd.append('file', fileInput.files[0]);
    $.ajax({
        url: ctx + '/upload',
        type: 'POST',
        data: fd,
        processData: false,
        contentType: false,
        success: function(res) {
            if (res.code === 200) {
                $('#' + hiddenId).val(res.data);
                $('#' + previewId).html('<img src="' + imgUrl(res.data) + '" style="width:100%;height:100%;object-fit:cover;">');
            } else {
                alert(res.msg || '上传失败');
            }
        },
        error: function() { alert('上传失败，请稍后重试'); }
    });
}

function renderFormImage(hiddenId, previewId, path) {
    $('#' + hiddenId).val(path || '');
    if (path) {
        $('#' + previewId).html('<img src="' + imgUrl(path) + '" style="width:100%;height:100%;object-fit:cover;">');
    } else {
        $('#' + previewId).html('<span class="text-muted small">点击上传</span>');
    }
}
</script>

<!-- 全局图片预览弹窗 -->
<div class="modal fade" id="globalImagePreview" tabindex="-1">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content">
            <div class="modal-header py-2">
                <h6 class="modal-title">图片预览</h6>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body text-center"></div>
        </div>
    </div>
</div>
