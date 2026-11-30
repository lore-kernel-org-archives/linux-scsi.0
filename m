Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020499;
	b=3JpZMA8aCsTlgfUYUndBiCXZYmeozZZQ/udqOq8aX2XOe8Hl5uady2mhKOzjrGFMxbap
	 oadkT7qjo03UtIudsDPJUkOXq6+uKCBauh+c1AEbRHvj1g2EdSXnoa7wkYCYlseFiMVyM
	 OHehE+csiZDxT/J1HXTAzHYMQxsiqQ1G0JKntAd5N6GCctazRsGON8St/FxaOA/HYgIGs
	 SBhuj82SFpTDZOVScdZiMTFPG5O/Vdu/RH586q3gx8OqiAdnN3NHAZZdjNRXMwPlcgmog
	 QeWc2F8XnpUGLL2Zo8D4IpV8OVnkO+WPhOwaBiTXXE5RZbY+LSez6KRmzjCoaTdomJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
	b=PI/BKTMtBH4KP4VHv3OsyhpFkHx/xlkmCeEyb7POU/GIy/X9C4D6k3Qn6OsPAuTBcpNf
	 JTb4EQBybnVk1a7iiZht149NQomsdIO3SLQ2nweh6ltuusQ+iRP/zJtp+2ju7GwAxWSvH
	 ++6CmRyr1rUkhGSUShPMd+izWbT0rzt2JP/hIdChy1T3KKl4VL3n7GDym/DPRgFAISK3Z
	 6/AZNc7TIxdHBwf5a4TKo7aERgkUiUbtJZeGlsJF7YtblCrnipDS0z/m7NoKqJVVZHAgm
	 un+YrK/vChmV3nDizNYUUMn732VC5nwePlvVdNGCNXnQ5bugd13CU3YaCOJKjDuLzPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UHhlPyJ6;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5BA6606A31C
	for <linux-scsi@vger.kernel.org>; Mon, 30 Nov 2026 06:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5BA6606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=UHhlPyJ6
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55bd96affd2so132076851cf.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 22:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796020498; x=1796625298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
        b=UHhlPyJ6y4J9yp3O24RjXnRN4sUhkRGmIFPFRd7wc4CeDL5kw6cQtTptt9kHniwUWk
         hsTGncu6YiJQ+DIzFcQZokyC1Y8sIshQOEIrkhI/vgDX4H4tiC7Kwd2l0xJH0sqzWbXA
         IqfMGBUc2Bj09Bc5rJ1Mm5f2vWRClb5CWKRnqvpjVY9AmgQZvxSrT0lX+z3cUeFs20sf
         Mjxg5iRYnfNmvaorzhygp/u+HMkQcYOX5WZ92iTfdUgxeQv7+/svS+dDZPburpjeAtcD
         dAyre0Q7SrKYaNCrz2d8+F2eJeIngjvSVAS3U0XLzXD76wOnL9fC94dah/AIzn6f1oop
         D9Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020498; x=1796625298;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YZfgBMXSU3sT8vImJE2yvnd22h6C8MTD8JMiJMwoETo=;
        b=EErU/RRSmzKWz99YX+QRYL6HylRHTkEoBZGDpBXkbP8d/NirUwnsa8HjfF2+aBEj4e
         mu7TFjRlbVQsNapHQOyaGewCUeAYCrwQaFmns2eRK4hgt/J6j0IiTjQeS1flhxDIYgtR
         7hG70PrtIsE1pnanUd4pS/BcF5+QJYsnTHtO1BxMNVLkbEpM76ZcdRBk28rBeupqQgFU
         csc93Ow3ltu02N5IhOea9U32S5dpvRcmgUnqT4yHNAFKcGNFd6AB79LJdQpQHnuPVvV6
         UmVXRYLu0Gmbe5SjtSjUWb8GM5sd6nZYDpAVPleqoKA422THV+y47/OYFXqvnRQDoZ2r
         NbQA==
X-Forwarded-Encrypted: i=1; AL+hErFjf/TWO2DlxcUT4W4Ll0Hay3dNSvz8/1+BZSCCLLAZ7IW/ywwoVK98PDuCXcRJk854jVuyGwaffMnO@vger.kernel.org
X-Gm-Message-State: APuU4Z8rvWWjAqf/eYfOvFun7coWph4ZGQtM82qFJ2bKtUEemvUcTLvo
	px7Eg2FcC+NZ1gihkdgJIltOVzzSaimnx5NXAtrc/DLhdUZx4YO14EoxtDkCmGeWCZA=
X-Gm-Gg: AZFdTZdBGAS8UOhYyMrbiYSnSGDG/7233gDTcJs3fsfgwI3vELPtTmTKdazWwQ2r/Ju
	H1HOOniBZgZaym7adgPPkWXc/ZuQu26iC45d6mKeCR46kliPDDAbiF38SRvDxSSufXmINAF0kJG
	hQZfT/3g76F9ALT4FK3sPUTPSPHUJ3Fd1+HgahpcC3oMBcYylOwgpRreSLSa9XqHOYyndCWr+Sa
	ktkbOazXj0BS0gDdiT4M/kSLcCIclBNIfxXR3kLl5OjBkSlVRKJiTI+Kqvfw/asEplADdHH1vaM
	mTcDOjiQEyeU8HSnMPIsyC5lR8DutRzJBL/JGITlfX9fA3d4LnuwPNMxOLUEc96e6MXtZUQE4Iz
	I21Sq02omQugeo64cbWwi1e9JN8x3UNyCZYSpp7citZqiuD3y0jGzqPYa757PXXxq1ghfHDHnv0
	ANQUXM+QcIHrtTUZmaKNY2VWdnATHzrUYM/QY3kgoZbXqpDb7I7xttFah9qkqs4XGj2DvzYzMw7
	2z+F64jTI2EWcgV3FEqBLMRILfBFLwRRI+DYiPloJ6kGVvgixmmMX8lT/SzV2Ugsb662a37SXLM
	Ok3fNupq7ifNFLrn7XLZeAlaCu3ta0ot4p0s2/gYY8sbY9mKk+5fQnliY09Cv65OkYiVxm9x9ID
	p9kqsdTgcpQ5Uu8ANlAdK3eY=
X-Received: by 2002:a05:622a:400d:b0:536:7f96:915c with SMTP id d75a77b69052e-55d6fbfc5f7mr571157141cf.5.1796020497770;
        Sun, 29 Nov 2026 22:34:57 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:c430:30ff:570a:a90e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921347a0b6bsm283018146d6.1.2026.11.29.22.34.57
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 22:34:57 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Mon, 30 Nov 2026 01:34:56 -0500
Message-ID: <20261130063456.58615-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

RFC 7143 Appendix C says the SendTargets value All "MUST NOT be
supported on an operational session", but iscsit_process_text_cmd()
accepts it on Normal sessions. With two targets configured with
generate_node_acls=1 and authentication=0, a Normal session to one
target got both target names for SendTargets=All.

Send All on a Normal session to the existing Protocol Error Reject, as
for other invalid SendTargets values. This changes existing behaviour:
a Normal session that sends SendTargets=All no longer gets a target
list. From reading the code, the reject path also ends the connection.

Named-target requests on Normal sessions are unchanged and are not
covered by this patch. In the same setup, a Normal session asking for
the other target still got that target's name and address, in single
runs on head and with the patch.

Tested over TCP in an arm64 KASAN QEMU guest. In an earlier boot, one
Normal-session request on head got both target names for
SendTargets=All. With the patch, ten Normal-session SendTargets=All
requests returned no target name: five got the Reject (reason 0x04)
and five ended with EOF and no response. On head, ten Normal-session
SendTargets=Bogus requests, which go to the same reject label in the
code, got three Rejects and seven EOFs. In earlier boots, single runs
of Discovery All and of a request for the session's own target
returned the same responses on head and with the patch.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Sonnet 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Only the TCP path was run; cxgbit calls the same function and was not
tested.

A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 03d618cd76721..2dd6aa6ed7ee4 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2197,6 +2197,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	text_ptr = strchr(text_in, '=');
 	BUG_ON(!text_ptr);
 	if (!strncmp("=All", text_ptr, 5)) {
+		if (!conn->sess->sess_ops->SessionType)
+			goto reject;
 		cmd->cmd_flags |= ICF_SENDTARGETS_ALL;
 	} else if (!strncmp("=iqn.", text_ptr, 5) ||
 		   !strncmp("=eui.", text_ptr, 5)) {
-- 
2.53.0

