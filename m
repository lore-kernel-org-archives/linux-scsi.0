Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798265198;
	b=dLtRCNIIhRW8H4dudBGCe2ttVSp5XCamIkMffPbuvo8VQFHxjsBRUbsHjsKO45rt455w
	 rvM1xFrEwqKDfJ1xAoJbaQkOJaxhSiLT/URr3OahkR+5mcGpyHqC25X0N0MXX4OhYHo8q
	 Zc1nQxSMGzjzm9sRNQim09+Tp9oXEu3aC1U6pYLEuj3Rx6w28Ipq54gnz5lqzs/zRrWJ1
	 dRUCWo1GhYvP2/GK5HLc/i9dhPqxfnNaptNRhO1+T9B7YP70T4ZEzaF/VMw7Jq+z9nCF7
	 ZMrrPDA8SzH8lUsikheETWKBtEgLnLGtcaDmt7vbjY1FeKIg7GWrof8+FZ8yPtLd71Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798265198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z7SoKa896VV6cGWrLy8aoDPc35zA3+xsYJgvO1DsbvA=;
	b=5pw3Cvu006Kf7QdcRF+KLoI2TPkOaM/9dW1hYMoOKF0pMCun6yFYS/wAvrFLE9aB6nbM
	 ljqAztaYrDvoW+uQXLMsKR9mv15hbNZxRoLk4ZfeEIvfuw3cX3UqjKB3hIMRRL81mbmbD
	 LKEJqfg7V2E+7yvcwsr9sHvce4BX5QVMnLvte2b4ZoLj9H93vOVqFyiyFBx8RFMXjt02h
	 dcGsRrMXlSDCYwt5hE/ezKnuNycPjDr8HFCWLEAcfrSlGLh/m00y2ZymEWEQNGmfpJmFq
	 PdnA6/GHot5ryUHMMCEc5BiZuCzse+IengJ/5OOoleVd0aW9TbuzpmqFb1Pf8qupS1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcsPaba1;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60B8606A31A
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 06:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xcsPaba1
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f596345d15so20191955ad.1
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 22:06:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798265197; x=1798869997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z7SoKa896VV6cGWrLy8aoDPc35zA3+xsYJgvO1DsbvA=;
        b=xcsPaba1Jhnl6o3N4WdjHFBi1ocfPFpcqNWUIrl5t+empE9PRH+nWaKXHhKATNMwq0
         /R4XTSi41avmKzIZa2mvAhsUO9wgS+MO2jcdi7caXX/yeFxMZBPi+bpEtl+zNbgXFz3s
         3q0kkgYxTaohLkq/lCsypNI82JpKI+pYaeRfZkmurrcTZj41YDor6RKj35u+V2ptIdOW
         HqSBMO7UNI3RxmoFwrvtMwSaXSOrkTqXSfCYy8IxOiSBr+2M7FUIjRXq042eJ5dYJppI
         ifubKNkAN5rZOiIPdrByUsL52lPiQyEXBsa95el8G3a15/ZInOv6rj8/bi/X7zjImP6A
         53HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798265197; x=1798869997;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z7SoKa896VV6cGWrLy8aoDPc35zA3+xsYJgvO1DsbvA=;
        b=CujpV1D1E00yuFyGAOY9Ak+BYNFgYQGx39IoQkr+TY3m3pa+XvpfggMck2eluN8jZ3
         QGOYDRWQ/Vvv0b1s8Up3Hs+jXrGEMcCOc62CcNtxUwJrZJ2BKS4FF1x8tU8vxRVq+FoQ
         Ol3joUjPNSxCgBdPq4z8BhhoGqhX4h1UhtxACPQJb8yBLQ3aKBWXVK50zgXg55WBgxAB
         J1/CpeYdc9FmFW5FhvL9amYqUhmZGB9uPaHYGcbUcjtR7K0IZhRqkkgubzn8qetmTj/l
         Xd/qrXQpCVRkd98yW1/KdO1U/v/jJXj+tZkXA6aY6cdvK/bEdOCpC5wXLdhGpMvejcW4
         30+Q==
X-Forwarded-Encrypted: i=1; AL+hErEsk7GAsXAfyodNMHrEUort9mUjePw5WlqF+5QnwdmqGmSDVWQUd+kpcSY2qn4sedQC8LilHhuq1XkH@vger.kernel.org
X-Gm-Message-State: AB4q+uEIYQwaZ1cGuf4oYnnPLGgrn1jPgbgsY9K5PzYiZ9pd3PVbyYlc
	CGqWUyieHkeXnTePw3yoZ6qly3SeOj2riNS++MeY+ZcbROHg0uhctTO90LAtFzVgdMg=
X-Gm-Gg: AZFdTZdjNvPzDmoIiGFlVMTB3c2BFAP781QHj6fcFuwDH/bwzPDLbALqdzEHoVK1GHG
	N8iuAQZNY2xmz2gs53UKUWz5dzIepWKjN1hZ7BpGtm72RMG/CSwTje5zc2i04epeMYfL8xzukjv
	Y9fRE8SUJcroJ+GvOQJIce6T161hdduEWQY6hU2Sl6BsbVi+YUpP2A4UID3lXsMXkPcFulrfk8N
	KslXf9LhTx/GSiwL7c4GZoXzqjtx91j3xPzQpCeroS4MsaNu3j7nUIw+eM0k+ha0/FiGrUgbcXy
	9eDj/fCFWBCjz7nF4V/CBL8XxGQFzXUePfhQ8gljOAhsxSzw4IYTuqhIuQJFMF7o//SZNqYA3Om
	5CE4FNKEPWZyhEWonSoATOJeliF1IuHinpeb2Qur2S4qU8JK/Lfp4y9JEBTvBrJtkozbkkmiV/m
	WiPxjf7sx6eRLsNdushTY71AIiPgzidQ1UaS7WpUs7MkhVYmymMirtBBUWEjTAWK5G22uyeDG62
	j4XXACtnj7360oaYCx631qpKnzqBxtRjMprmTx5el5unaidUkoq1uYYRrtrGLbBKSzBcB14BNLx
	gzT4bjV6nLNRmJlSHKrbyw+RjeuMjUZVbrfOIPlCFHaFLy1kkUXX7WUtxwemF+fGpkvpx4o0pFS
	yrL3CvhA=
X-Received: by 2002:a17:902:ccca:b0:2e9:787c:8e68 with SMTP id d9443c01a7336-2f771b058c6mr107299585ad.0.1798265196963;
        Fri, 25 Dec 2026 22:06:36 -0800 (PST)
Received: from gmail.com ([117.129.60.29])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm26978235ad.15.2026.12.25.22.06.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 22:06:36 -0800 (PST)
From: Yue Sun <samsun1006219@gmail.com>
To: Doug Gilbert <dgilbert@interlog.com>,
	linux-scsi@vger.kernel.org
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
	"Martin K. Petersen" <mkp@kernel.org>
Subject: [RFC PATCH] scsi: sg: Check opener credentials for proc writes
Date: Sat, 26 Dec 2026 14:06:23 +0800
Message-ID: <20261226060623.92423-1-samsun1006219@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The allow_dio and def_reserved_size files under /proc/scsi/sg
control driver-wide settings. Both have mode 0644. Permission to
open either file for writing does not imply that the opener has
CAP_SYS_ADMIN and CAP_SYS_RAWIO in the initial user namespace.

The write handlers check only the writer's capabilities. As a result,
a file opened without one of the required capabilities can still be
used to change these settings if the writer has both.

Check both capabilities against the credentials saved in the file.
Keep the existing writer checks so that a task that drops either
capability after opening the file still gets -EACCES on write.
Share the check between the two handlers and leave open unchanged.

A static analysis report prompted this review. AI tools assisted
with the patch, changelog and regression tests.

Signed-off-by: Yue Sun <samsun1006219@gmail.com>
---
Should sg require both the opener and the writer to hold these
capabilities, or should a privileged writer be able to use any
descriptor opened for writing?

Documentation/security/credentials.rst recommends using the saved
file credentials. Checking the opener alone would relax the rule
for a writer that drops privileges. Keeping both checks restricts
descriptor passing when the opener lacks either capability.

Based on mainline a79543c10b20, which includes the conversion of
sg to proc_write_buf. Built sg.o with Clang 18 and W=1 with
CONFIG_SCSI_PROC_FS both enabled and disabled, and with sg built
as a module.

In x86-64 QEMU, both kernels passed readback, restore, invalid
input and range checks. On both the base and patched kernels,
dropping either capability after open gave EACCES for both files
and left their values unchanged.

A separate test of the helper with mocked capability results
covered all 16 combinations. The new restriction on a privileged
writer using a file opened with fewer capabilities was not tested
end to end.

 drivers/scsi/sg.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/scsi/sg.c b/drivers/scsi/sg.c
index df955896e65f..e3c13fdf5edd 100644
--- a/drivers/scsi/sg.c
+++ b/drivers/scsi/sg.c
@@ -22,6 +22,8 @@ static int sg_version_num = 30536;	/* 2 digits for each component */
  *
  */
 #include <linux/module.h>
+#include <linux/capability.h>
+#include <linux/user_namespace.h>
 
 #include <linux/fs.h>
 #include <linux/kernel.h>
@@ -2353,6 +2355,13 @@ sg_proc_init(void)
 }
 
 
+static bool sg_proc_write_allowed(const struct file *file)
+{
+	return file_ns_capable(file, &init_user_ns, CAP_SYS_ADMIN) &&
+	       file_ns_capable(file, &init_user_ns, CAP_SYS_RAWIO) &&
+	       capable(CAP_SYS_ADMIN) && capable(CAP_SYS_RAWIO);
+}
+
 static int sg_proc_seq_show_int(struct seq_file *s, void *v)
 {
 	seq_printf(s, "%d\n", *((int *)s->private));
@@ -2366,7 +2375,7 @@ sg_proc_write_adio(struct file *filp, char *buffer,
 	int err;
 	unsigned long num;
 
-	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
+	if (!sg_proc_write_allowed(filp))
 		return -EACCES;
 	err = kstrtoul(buffer, 0, &num);
 	if (err)
@@ -2382,7 +2391,7 @@ sg_proc_write_dressz(struct file *filp, char *buffer,
 	int err;
 	unsigned long k = ULONG_MAX;
 
-	if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
+	if (!sg_proc_write_allowed(filp))
 		return -EACCES;
 
 	err = kstrtoul(buffer, 0, &k);

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
