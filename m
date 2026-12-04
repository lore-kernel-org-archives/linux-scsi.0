Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796363262;
	b=gsxtTyLCSLDonUVe1iXGGuATUYfpAIM9ydHns4i7Cm75LWvvK59NsDkOP4weOxQySkiC
	 abvgvneSKKTow310iTSLKvROgEkQvLerpqDNl9AVJwhTjAYYtCx9o9bC1vyhvLIKRWNGw
	 cldG5uLKnEh9KSoaDv8mfbHNJ3DWlOsgFGUJ1ANrf29oDDOi1K1Ncyv5NMcvmDuoZs+Ts
	 GjrNaP4NMozn3Vap5ZCsXisVYKjHVndheZtnJdTOOzxbfZLuQjTdaJYjz1swEsOL5dkLj
	 MSok8BUKFo71lTigPUwc2NYtoIuVIFCkfEXr1S0XI/jARxPgeZGnp1pCzbvtX7wlGjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796363262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
	b=L6utaYygjHJFitVsm/UcLaac53cH5+JaYTZhIvvss3363/5bfsrnioyGCCnWzwLL22nm
	 no8N6PEh7hwz6vZ3GWdt/NeT/r+vPD5IrmpSyI0qeroc+iuCekAslyZHbRMFL9UEqLnIb
	 i3VLT8VqxL/Ui0L6+HFxqUxabH5Jlu/Oaz3PfZHPyB1RobbjrZidojF2rZG+FVkG2JROR
	 BvreyeYnnovhTJX1igYRWac60S/VatY0GMhXKLbyF1gg27Lz9C078pBmo6aExUuDOvkOu
	 UEdOWh6zgI2NYOgBwOsvMfgYn9rYIRpaZPpqExWXxdAVFBz4+CuadSJV2d6kZ6ao1Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="jEn/imgb";
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAC4606A32D
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 05:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBAC4606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jEn/imgb
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55d2f5f1e26so4760771cf.3
        for <linux-scsi@vger.kernel.org>; Thu, 03 Dec 2026 21:47:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796363261; x=1796968061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
        b=jEn/imgbpAcFnaMMKFuKYJBidwx7xFREvd+V6/9m4fBKOfN2CdHtmJXc9ni84dQNAF
         LRRTdstooOkS5pdwuLcZo2gfQFpvC33inztkhWXUhZAPNGu6yyv0HS6leZIrhOonNIsC
         dhm2sDl9VU9FFpLLKDXJBsjIblYSJFipGW+PSmjr+xL9UhYxzwSGGBYr3CzmxQFto4mZ
         MIOUfGX7gLWfGUtKbOFmp5gY7eEJXU94wwveb+C45Przx/I1IjXOLf5M7n77yRO+6ubQ
         Ete+SpFf7arWpFvQXInlXB/i26aipII/f5SgZNYf/8gOlazmABNr0zf/DKAB/exCoOXA
         irUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796363261; x=1796968061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iC59lZV6K0NH299CPSy66ZBhAHecdaAQmI+n3zB07ls=;
        b=vjI9lqJibCKwmCXxHcRfGQ5PXFFwXF8dhHQayAfLntC+JHsTYhvpMjeRcVW14camnx
         UYGJE7P3tEZTu4Yl08UgNagURchT45lBlXE8THbnYfJxRYhHKVBoLafiVDlasVfKRgUD
         MXnFXIsU3hdG1+OO7ODyxHcxz4rekSd5CJWiZWAPJzvgE+7JP8AT2Twni17CwE6mdHq6
         p9wgs+kdwalR2nleC0nYBB0h9USWQdwDJC8cHxJCUTSGEFE2azSvHtHt83tEjyqKhwnW
         rtqrP/wHZyLg8bYKndI2wp0mC8PWf9IHkBQf5pC6DjNyDCewBC7hfp/nXHgKe08drj3f
         aZow==
X-Forwarded-Encrypted: i=1; AL+hErEf9Ze1yK16VIHN6QJvrGfDitB4nmHR4RRlD/ZHcnxVMtMmv50gcgtGfvGifTV0jWAQs7u5jrGkRNxl@vger.kernel.org
X-Gm-Message-State: APuU4Z+bmbPOJWv+y6yAZjMj9Bo+6BFKIkuBUbXsO/M/6BuVVLzFNOlX
	Ra5qwXsq4HrdKBU2YZKFSpqe6DR6CnQ1phtWcsgSD56xHvlVwWma9oTuC3PtSRNy/gU=
X-Gm-Gg: AZFdTZeFNyl0C2MQm/+zPdeaLsaTEPHo/Z9tToFffn/XowdzwIfjMmiYnugwMgQ0m7G
	SVOEoWeB3d0XkE/SA23Dy2sHnUJC5HMpEyafAWmh0KFd/RBJ/2IIi+XfIwL1pTnieYc3FAuUbZU
	icu6nHV0ANylXQ/b4VWeqFe8eAEHyZpvXMcZM6Esporp14e9g+rgPo1Lg0vMq8VXEV6HSnvtd8a
	ib9z6Oy0kY53CDfA2EGteEhs3R3b6pCcDgPMGNknIw7qq4T4FDmNtGU1R/kDsO6ODDEJqu8K+la
	LWd+7eaMoCCMwToEDKV7Ky5NI+xETAUwih54v4HiutvjF79hgHU0gvNB0xPpjTkTQrJxS/0gT8b
	E5cJIJosDtgC+swpQl+AFiGSIWgBhMnJH6qd62+3ZdX/WOrmyuMTr5qbW4iTLZeiGcesRBC75OK
	3QAS8JsEnAN295/KwYsU6ARPLZhMEaxPPR2WI/k0oPnrA6jScIrMr2BagRFubClAh3J8nfzEesT
	geHJWhkLjqUFoVakl/Yl4/vW9M+Sx4i13fOtTLsGP6n6Q71xxCYdA40u/JYF63ze/BY8olACV1C
	vTF7427N/dLx90PP1MhHQn+F/FuVx0wN0XyVfSjMrb+/q7cWGVyxEU1zoCmproa6O5hBdvmAQPo
	=
X-Received: by 2002:a05:622a:1f11:b0:55e:e8b:d278 with SMTP id d75a77b69052e-55e38972999mr14608261cf.34.1796363260958;
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e3666ee05sm12414581cf.20.2026.12.03.21.47.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 21:47:40 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v2 2/2] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Fri,  4 Dec 2026 00:47:35 -0500
Message-ID: <20261204054735.45435-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204054735.45435-1-bugs@stellman-greene.com>
References: <20261204054735.45435-1-bugs@stellman-greene.com>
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

RFC 7143 Appendix C disallows SendTargets=All on an operational
session, but iscsit_process_text_cmd() accepts it on a Normal session
and can return the target names that session's ACL can see.

Reject SendTargets=All on Normal sessions. In testing, the connection
now closed and no Reject or target names arrived.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex), Claude Opus 5.5 and Claude Sonnet 5.5, and both
were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/
Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
generate_node_acls=1: ten Normal-session SendTargets=All requests
returned both target names before this series and ended at EOF with no
names after it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 7bf4a3b0998f..eaaf0a4177b0 100644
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

