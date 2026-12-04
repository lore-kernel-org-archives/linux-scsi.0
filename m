Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409793;
	b=Eca7C1UrhbP8oIOrWrj0c/z9y4nonTmhau0Ab9nAB5dIbxuVmzrpx2kKl7wBcWw0NLyH
	 neFcsOrgQVhU3TfODlvzG/EWEd2TKmIKlVqgVcTWzBhd20SvOhafyWrzgrvkPbgj+GBUA
	 jHMfddxquJgtWZpufL/KHenw2N2qPLWux4g027aT4765xm/JpsS2/6Lhi0OU42gl6h2r6
	 5EdiHvKwMoxWmYVu5RjNJB44iQnNCjbLJ1vJ56nDp4pE/MyFFC8If7wMqjkVxnMNHze6k
	 NuoZCncPPQuKDYvAjNLz76QRPMv9ORtcuXEfpLtWEpKiFmXvc3GfPrKD7dAvnDKByqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
	b=oJwfCzGVLKlPNWVU2jNUflIcsatbSGWkKJmpa8lWrtScdNhAwh6XA6f3ZDxTvNks54NB
	 vsvRKIPjrvo01/Nt3mycolEeSVDURi8GujF88I5uW+A3BJ5xEK3KyaasyVWoVaYIT/wFn
	 Ti+hiY57k1mf5qKDqiBC5vrKZy79I9mJJ/sSzVePUah1RtT19rXK2WdeufCF0Oj7tbvi+
	 2mVejphQdS3q8GhWnNSpNsanhzL3Z51uxxtNnLKDsZz2u41wypHQgR2tOD2czIbSFt8AP
	 nZg3ALvOBFHgbiK59WOZfk5OSY4BQI7O0qkBpOc99xPqBzrM1YDUfDdKiwouoRmYuFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yauy8BlC;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16BD8606A6B6
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16BD8606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Yauy8BlC
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d3563e50eso18692111cf.0
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409792; x=1797014592; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
        b=Yauy8BlCHTfxt+z0YlUrW5r+Ynw/vK6BcjNpfQYHCtP7YxWCTVXb4N/EZjP2QeuDjl
         XEPKNDKNOq86LRrk3YSr3olrFtIm3B0HO/prLn0tnFA9fReDnoh0J8+pJgXRbBacwjEz
         2E0nR7iC7aQGJtu4BvKxh/gxsdFPQSdUbjxwQxn8xAQq1lu/tlXDp4/ckjDqlrWq+eCG
         GCwJDVJQQxpmKevE46GZRYSd6i4adiH0V6ppv1xo1YTgd9lEvgoDJ5Z6ddJEUJUpeCyH
         tBZDKN5WGcEyp8M7178B63xosgeMJ/qQ0q6ksYl9sCUbUedYO+MsL0V28k8PkK8fqUbP
         r2tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409792; x=1797014592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VZAQPfC7otWe1NnClGr6ajQxsKSy5ZWPLa6TtTM0/u8=;
        b=XRomNqmnzwXuO9NHlSjhLmHcptA+JEKrcMXNQ2cV1+cv+AIsGHy/TiiOlglCLxJL31
         mc/+3xnYQ5ha0kLk+98jSZAq/5Nzv2KLJiafJbV4H7lJjZ8jtjPi0V48RRjcSCzmPIFY
         uc05Ec9g8/iHEE0rd2txraNHxcIt/pxMi9GhEhu16nV3i5TuMUpDhbZ1VD/v9E/Y/TVh
         KDCv8KvcE6Ft/EfHbT3+4K0QJjXbeimS5XMeRDBndg2WlwT12hFC90beJEWIBlHAkh8k
         QXTlPP9Ohp+P5Oc9ejSADOlg8Fo4Sw19iD22q8nYMdEpfTpG+ylCe5EShWQbahB7KksP
         OQ4A==
X-Forwarded-Encrypted: i=1; AL+hErG4/NYdYqJk3F+yz+yY/knwF39MGBoVHYHwYDLsnPyPECF/02vgMY4X/T/OY91wesUdAlD2cU6oQCza@vger.kernel.org
X-Gm-Message-State: APuU4Z9eFAfH5kH1rPNIrwOYCgy5eiA6EUrBUDH62Ju4M/YdOnG5IYIO
	EWfOm1hBpi9MihN4VwUwyX1d2YovAqEZQshYgNy7ZyfBPPB3THg27OGixm78XXacx2Q=
X-Gm-Gg: AZFdTZdKjuvICEWHYE+L5cpKAHPGZnBovkxQDR5fZbI8sEiitKrDdnvn1rWyLmEtspt
	rS/+a2YaYnMEK7iN0oa0H17zE8s9A8u71G2/uxt78SujkDHeBjEndx/zACrRn08NmyQh9AQwpV5
	maqCLiXJHmGXKAGcCmTtf8RO3pkntaLEQUdsgv+oTUxBqvQUmF55sgOxB8H/emoZ4Fv175va5hR
	dR//i9hzAkLD5dwEBFjUoLnEJNasDQaasIb7Fmy67RQaPUz7QAKsHUpq0PpEXS6fNoQ85CQazgi
	rCfA61+P7fiNe6M5x9gcZ63e5TCDtI+KVbknUEahvfCNZDOrRII5VBh3YU5xOby6mwRSzXbh8p/
	Di4D+QNPk31gNDI/Qb2qnirdug3D3vxDqC/vRHGOBspUxLmhVpv4LrN65GyhhEE2buPyaJiNXJG
	KS6lCTnXJEstCNvfxJslrIyGM9aOdR1+atR3+szNK3XOiK/gdfrbAtRa0AYsZixWsEWO9r5EerM
	sUzQM+mnhyqVwf7RDIhC594Y4I4gweCzlEJ3mDxhdcuImQb36MwqS7XqShV/5OtR0iun0fF4cU5
	rpX0eOUBKKhl/ySYpcNFeeLcflcaLezXGrpHlOfGz/mKFMypTs30UQOrnlpf/geg1lQTw2BWgFs
	=
X-Received: by 2002:a05:622a:4a8a:b0:538:10e7:da7f with SMTP id d75a77b69052e-55e38d7e877mr42454081cf.46.1796409791922;
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 2/2] scsi: target: iscsi: Reject SendTargets=All on Normal sessions
Date: Fri,  4 Dec 2026 13:43:09 -0500
Message-ID: <20261204184309.70952-3-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204184309.70952-1-bugs@stellman-greene.com>
References: <20261204184309.70952-1-bugs@stellman-greene.com>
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
and can return the target names that session's ACL can see. An empty
Text request that reuses a NOP-Out's ITT reaches the same response.

Reject SendTargets=All, and an empty Text request without a named
target, on Normal sessions. Such requests are now rejected and return
no target names.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The empty-Text path was found by the Sashiko review of v2:
https://sashiko.dev/#/patchset/20261204054735.45435-1-bugs@stellman-greene.com?part=2
The fix was drafted with OpenAI GPT-6 (Codex), this changelog with
OpenAI GPT-6 (Codex) and Claude Opus 5.5, and both were reviewed by me.

Fixes: e48354ce078c ("iscsi-target: Add iSCSI fabric support for target v4.1")
Fixes: e4f4e8016e68 ("iscsi/iser-target: Support multi-sequence sendtargets text response")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: Also reject the empty-Text path on Normal sessions.
v2: https://lore.kernel.org/r/20261204054735.45435-3-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/

Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN: a NOP-Out
followed by an empty Text with the same ITT returned two target names
on v2 and closed the connection with no names on v3.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 7bf4a3b0998f..133fc4f0d9bb 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2186,6 +2186,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 			       " discovery\n");
 			goto reject;
 		}
+		if (!conn->sess->sess_ops->SessionType &&
+		    !(cmd->cmd_flags & ICF_SENDTARGETS_SINGLE))
+			goto reject;
 		goto empty_sendtargets;
 	}
 	if (strncmp("SendTargets=", text_in, 12) != 0) {
@@ -2197,6 +2200,8 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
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

