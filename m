Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945086;
	b=4C93aKNBRlSN76kKLZxw+ewF7OnpEGwueDBm2hSHQCwqNQK1NrTf5hkrfn9aako9nMem
	 kyhnav4Z0jQs1kBHliLKUM5irj73bVHOnZV4/ZLMbKeP4TcbkhW1GG/1za9HSmI5QWxVj
	 MkXsT5iAP4sevgaeyxDgIsxgHI/1zTV9Q65F7VfIK1L0Rh8FCfL2q6mlsI4XrL3CLH1XL
	 DR/LFucugc/X4qPVKhYo8/tE1oeb3J9aIHY0T7jxEIhOvOoIajigqiB1rrrHL3cCDe1h/
	 nqfd0nvialBDcn851/y9xf8i/31joz+v8jRfZHAaEaVKl62re4ck4eeoXCTWHiY/Iyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
	b=V4tPdU27mB9P1vxJohJpJCpxcEYmiFhJaawbUaTCR7Jj1TRD3lFXvfZ/tUo4mN6YmYMr
	 GUIJORm/IRD4OhbS+f5snjVWOFN4csEVJayMjOU2tJ4XSKRMJhvdtJuM4jaLcnl28fcUf
	 iQhRKtS8WzmF083XQjWjEOlcGLnt3tYJzU3G3Eq7Ss9yYeF6l3l5SKyPpUFxmC8vJ92Iv
	 wyrNjsEfGoYupEJYtB2LUI0gbsacYoTp4hDfU4gb4+MKBSE0TgQy0L0mg/WVwmeCHihDi
	 +c8y2koCS747nK1YyKHgFxI0jM1RNWGz4Q2TsP3RaavD4ZGZQnRxg54XhJGuXFqnQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6J91BRH;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F91606A334
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 13:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48F91606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p6J91BRH
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso456149a91.2
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 05:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945084; x=1798549884; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
        b=p6J91BRHKmT4y4t8mg5Gt4pvJjCMc1hEemnynp8e3UOJ9prGcJw84URK2enhSN0gRe
         yMAII1bbPXem8n2xYXuZtyL0zGrokDHB+6YfzZk04LNw6DY8WEnY3wIrl9TfKNuJmqQz
         NbTpwToXNLsKoCLwrMF36rMb5E0lSOF5N7pABuiZlwdzmYRUKb4R35YhtjNdP3w9fRVg
         0LpbCyRq/V1vTbbYNFh6STPDirB+uFqCLXaIHzLZyBfukWZqy0DmFmKpvu5esUelGsc9
         kmV84E5q4ectdWB+Qtqs5xeO2kdLt+lecIKBK9ZfK93xd1kiEXBtBiDuaC0YJ2/UlXXl
         It0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945084; x=1798549884;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=48U7AmFQ4l7mw7RT+o4LOBdVp+JhIl/Pf3u16xxiAPE=;
        b=IK01rChaUB8WXJcYaoPvuboCddAzp7rnsBiXkShb8xG2pTc2zFz9UlMMgB75mFq21l
         01XovqVf6jCb3rkc0O6Tjw54swNkQUWQOfnlGnjMqO+B5idoF/SAeB6sabjF4X1QwyIU
         GmY59C76BOuyJkQF8hUKVMSuGfD5wQ/JidpqvkevlJ8U+Gr0lK8VeU901SRRiD7oui32
         4kcBOuSPRqTVJJcUAUxu6dyulu1zaUxuxPwaqNgt/pFUVczewy49NX14NfK53HCDAT8f
         RKf2vJxullqb0oa2+dlKiucAfQyI6g1qZsXe5Zza6PNUHRcImdzkPNzyx7iI5caAx+Yz
         /Y3g==
X-Forwarded-Encrypted: i=1; AL+hErFW2zNJc++6GDIsg1JxjI2lmI9Uq2UE1sGLXV6Xw/DvakItj4CskUw9QgQXpdobpRhmy7837Yy1OoY2@vger.kernel.org
X-Gm-Message-State: AB4q+uFyjD2Zzn70C1YzlECwX4bS19f2rY7tGHIkl77kQkE4JaXLuY6v
	m66Aj3qREvHhz6/PqwrdAuCB51Ug/RsrMF4CH2qine/km2FjPmjHDe8=
X-Gm-Gg: AZFdTZfKchjfBv0lRlUyrhJFzilmgROyK6m8W4QnFVRpBIqFSMyMdl4TL58YoF1jQKa
	5V2R9gKnp1NUpyfL6eiqReaqn6flWGwPyOkgsrXs8pOyzs00sF6h4Lo//IB+6vOUEJ8b7HuOpqN
	zloydTrtFoCe3mb3eI/yB2JdPMyPRI6B4AIkxIabU8OnWu9TkRAB+Fh8u9OZ9PHQsh3sQH4aO40
	jMWsw0rUfMnXbGAzl4vLr2TZhw9kxoLpByR7+LV3nKRN2H8zRn3BmJ2clFRpEK2CUBeBR8n3fxi
	sHhsry9PrNkrPQM4MFpNAXgIvt6fxwxh80Az91rTQ2xcw4hGWc1mL3B+ETy7MXQJ30DWmvg/Ko7
	NwWhWtRJw8zQFnLIKcezQxcQTec+ra6suxCDi4DStcQ2sUoFpugdjBtd19WjBwQpSd2uExEe82Y
	E22bmtCYdzaLTcWJ2lal6utVv4KCBnuDgxDeYmyPTI2sNoqoOQmYSycbE2D9d2F4pNAfwrEpqlE
	cdv3ygb1gU0ttvf6RaEPxiqHwUgTJBRPkPuj7SR7hxU8onygjdDuK3k2Vac/mEq7B3iPJXqIxM3
	MMGicF8zVAO+UBYWHQyw2HxNJZ01E+QgO1qCA7vcacLjPaCgoXN2hR63VxeFPYXcggd2SgILKts
	RRUqtRpmqpHGkaw==
X-Received: by 2002:a17:90a:cf01:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3bbbb49107amr1220582a91.12.1797945084446;
        Tue, 22 Dec 2026 05:11:24 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm7839842a91.4.2026.12.22.05.11.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Kashyap Desai <kashyap.desai@broadcom.com>,
	Sumit Saxena <sumit.saxena@broadcom.com>,
	Shivasharan S <shivasharan.srikanteshwara@broadcom.com>,
	Chandrakanth patil <chandrakanth.patil@broadcom.com>,
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	megaraidlinux.pdl@broadcom.com,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: megaraid_sas: Do not release host resources when resume fails
Date: Tue, 22 Dec 2026 21:11:17 +0800
Message-ID: <rc-900-20261212-vc-371-8a80dea2ddbc@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

megasas_resume() takes no reference on the Scsi_Host, but its
fail_init_mfi unwind puts the host that megasas_probe_one() registered
and frees the controller memory and, after an IOC init failure, the
command pools, most of them without clearing the pointers. The device
stays bound, so a later megasas_detach_one() (unbind, rmmod or
hot-unplug) frees the host and the instance embedded in it while still
using them and, if it gets past the IRQ teardown, frees the same memory
again and puts the host once too often. This happens when
re-initialization fails on resume, thaw or restore, for example when
the firmware rejects IOC/MFI init or the controller-info DCMD.

Leave this teardown to megasas_detach_one() and declare the adapter
dead with megaraid_sas_kill_hba() instead, as the driver does on other
fatal errors. That refuses I/O and ioctls and, except on SR-IOV VFs,
stops the controller before detach skips the flush and shutdown DCMDs,
so a stopped controller cannot complete a pended AEN, RAID map or JBOD
map DCMD into buffers that detach frees. The IRQ teardown that detach,
shutdown and the next suspend run after a failed resume is a separate,
pre-existing problem left for another fix: if resume failed before the
IRQs were requested again, irq_poll_disable() never returns on Fusion
adapters, and on MFI adapters free_irq() is called for IRQs that are
not requested.

Fixes: 31ea7088974c ("[SCSI] megaraid_sas: add hibernation support")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_MEGARAID_SAS=y CONFIG_PM_SLEEP=y CONFIG_COMPILE_TEST=y (object only, no new warnings).
Not runtime-tested.
Trigger: re-initialization fails on resume, thaw or restore (e.g. the firmware rejects IOC/MFI init or the controller-info DCMD); the later detach needs root (unbind, rmmod) or a PCI hot-unplug.
Found by our LLM-integrated static analysis tool under development.

 drivers/scsi/megaraid/megaraid_sas_base.c | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/scsi/megaraid/megaraid_sas_base.c b/drivers/scsi/megaraid/megaraid_sas_base.c
index 5e1aeec..0948495 100644
--- a/drivers/scsi/megaraid/megaraid_sas_base.c
+++ b/drivers/scsi/megaraid/megaraid_sas_base.c
@@ -7799,7 +7799,6 @@ static int __maybe_unused
 megasas_resume(struct device *dev)
 {
 	int rval;
-	struct Scsi_Host *host;
 	struct megasas_instance *instance;
 	u32 status_reg;
 
@@ -7808,8 +7807,6 @@ megasas_resume(struct device *dev)
 	if (!instance)
 		return 0;
 
-	host = instance->host;
-
 	dev_info(dev, "%s is called\n", __func__);
 
 	/*
@@ -7869,11 +7866,8 @@ megasas_resume(struct device *dev)
 
 	if (instance->adapter_type != MFI_SERIES) {
 		megasas_reset_reply_desc(instance);
-		if (megasas_ioc_init_fusion(instance)) {
-			megasas_free_cmds(instance);
-			megasas_free_cmds_fusion(instance);
+		if (megasas_ioc_init_fusion(instance))
 			goto fail_init_mfi;
-		}
 		if (!megasas_get_map_info(instance))
 			megasas_sync_map_info(instance);
 	} else {
@@ -7930,9 +7924,11 @@ megasas_resume(struct device *dev)
 	if (instance->requestorId && !instance->skip_heartbeat_timer_del)
 		timer_delete_sync(&instance->sriov_heartbeat_timer);
 fail_init_mfi:
-	megasas_free_ctrl_dma_buffers(instance);
-	megasas_free_ctrl_mem(instance);
-	scsi_host_put(host);
+	/*
+	 * A failed resume leaves the device bound. Defer cleanup to detach.
+	 * Stop non-VF controllers here since detach will skip shutdown.
+	 */
+	megaraid_sas_kill_hba(instance);
 
 fail_reenable_msix:
 fail_set_dma_mask:

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
