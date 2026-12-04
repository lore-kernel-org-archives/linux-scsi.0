Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409793;
	b=tmcjLG+JqSoWMlvHDjj1aPT162ZyckBfX9kHRQ+52dxzYe56kfco8yB1ByG3fRY98Sky
	 D4ickxMBaYPE7Sd1H9Snixb4IPcmzkRPN/Di6rxYwARJAM3NWZNe3Q3cgTNdbzMUStwpX
	 DQb6nNz379CnG8uqCSYe7la/K111RJtaICkja+QO1LtRdUT1s82KPISw3DEe/zaY4QH3y
	 kcn/MHQjCHCia7FS6Ckbd3ndiFfZyBoa2B93uL4vb+JOqvLezIDz1ilxoO1csLqp8Vt4i
	 ZvA+jbP4XiBoGyc+dq2deYcomDa4alX98hDp95a3+cgH6caQZfctI3mkN7FlGngwmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
	b=vxz7QSObaXQKoSZST4tlJQiJQAtQtWM0I2TvkUPOnTpABkfFHBFYgY4afg+obyLMNwKN
	 zEl1+xkAnGvyrbAr/hG4N/JIBbm6al5UYR0Qn/3wbRG6c3FB1SZCdZta0K/W4VSrYBlrr
	 ywZnSmfIr4KJc12+rtthUKPq3JcMrk7uooHVfduy3zsik2F0bO4YiU9ry2POwfGLOQgSc
	 uaOeZf9eWFYQ0v74GeR+AJ/f/nO+vQTa4AhxTFQjsBoPKWf/aufEmtpG24veSb4iu7eMT
	 fgPj/kOG8UfvIvXQt3LkoXUlQkTxSas8sJ6Xj013YzmgT3x62NTe+bwB77ioYM7V97w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=stQZce8T;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A719606A6BA
	for <linux-scsi@vger.kernel.org>; Fri,  4 Dec 2026 18:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A719606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=stQZce8T
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921d253bb28so12526196d6.1
        for <linux-scsi@vger.kernel.org>; Fri, 04 Dec 2026 10:43:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1796409791; x=1797014591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
        b=stQZce8T7OU8RSOpQtTDGHnjpxfG1f8DkMZ/wCTtKtlZnx9th+Tim8/7h5Z20+W3jx
         3mPqBI7tU7uxDtV8gc2O9XyHwKq2r2r0qk0tAwOuInowbRmqlV7rFMXd1JEBcSFByw6o
         CFg0nn8TmHawdS/XyvQaC6MQXR8Mrewr5AG4r0kRQGMlRKmTYvtv0N8J1PV821SNOIfK
         w98L2vFK9A5+GnHiwiMImEGefjsPEXQzWqLuSdw7t0uQHKaQBP3We2UMjQH4ofiCTEca
         /yEnNvCZWUKK71JUO6/K0atA+VFOaYb6zxWsu2xy2N7Hlf5HB9LRJYsWszHbnO24jzjz
         JEFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409791; x=1797014591;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MgdVMH5lB1nhFJO8saXvveepj4XKeeRLLqYjGvquBKQ=;
        b=Gg8i028Cpwl9NdQ35g09xGfoyRXkpCVqB9SxAPseEUKCMkYK/G8+Q4j4JLJ7MSJQnR
         aF9h9PvE++NMY2Ak5QRrqwzDn51HahA9Hk7/qXElHocl3/6/je0ZEz1GOzL66pAC1Ddu
         k9UWDILsfEsOkKAXjNdve/tQRw8LmNrsynrgwT+E/bF0ZjFH1X8xUuhqDRtoKCghzLFI
         Mp19Jo7sAeSQW/MHnhPhPZ7frVRGuXGNWqkxTrKn7BhuPEssur/F2iY9AIeufCCuBdD6
         v5yBQOz8/qg05wtwxdduSXp9K7HhteTURbbB5eAs9TFZ2w0VW0XHv4IyXQeY81zpn57G
         nbpQ==
X-Forwarded-Encrypted: i=1; AL+hErF4ARpU7yMMPueMxqpyXiWVqsILD2c92cI6NoLktQPzjOz8N0RJq6dbd86ErOtBcN0HdkaLtsq6N2Lm@vger.kernel.org
X-Gm-Message-State: AB4q+uGPby2z8VVOn1PQyGfRTVfpHqWnCeoFxQgQi/cIczDW7JXTCOci
	8ajXGRGUm2dJhD7rAkTnSD4vFCymEP7Zp4Hqc8h0jYD3Pp6ik7tIgKI0lmWPMing3AE=
X-Gm-Gg: AZFdTZfRNRyLyy6N7gWgS8buaLYcnFgtrEMCRbDPR6T5fxCzuoUXh87ELlpOK2vrinH
	MocLYLxjNwKGeFR1fjwER3e2AvwTpcFWgkOiyHx0apBEI1NTJmXx9hJDfbHmqXgMP/0tHPVVmGA
	HxTBnEp/gBHaHgeWlddU9D2fJq/m1exqR+G0uM4MK0CkKEYMZHngXCtvUxW4SU7huYaetsQ+3xF
	0tHYxXyK4YSSyH2Gl6frWFaRWOtoUZrOgpvZAqd0rhAoTa57QPEh+qIbJpTYt1rYj/RO3Zsrov/
	JPo/Nwg3PSsfh/Cjg4ZKI2MfeHAqf5ZcQRc9420vzZPENCh8TMkTPNZP8cGtRqx1QJLj1RrKo8V
	lujFjrVN01zIfV57ffTewOoES8+TNQI2Y4Us99+p/Frh6saF+imdv0GQehBFvWtJ5EtYsMb/pEb
	ef56O+7L7DSx7GrQlOfzxKCpsAXwGD24OVNCekqIK/ONPtFY48RqQwwFS5HIMDt2EBaB9tgXo5t
	dE9nzzTmjUlMHoHHrckbp0YQSgVF3MQxpGd1D4KFZqiQ64U9jrq4GuTJTCpqIzQLJGO4wY7cCih
	W+pmtV3CM49vLtbAZTJBVaA6v842sF8X+cx6q72Ub4TmKVk0Yq0MEuHRxH9LdNxpu1heThxvLGE
	=
X-Received: by 2002:a05:6214:d02:b0:91f:19ef:9ac3 with SMTP id 6a1803df08f44-921e247ca0bmr48309896d6.43.1796409791385;
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:62:766c:1c4a:276e])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05628bfsm28591146d6.13.2026.12.04.10.43.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 10:43:11 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: Mike Christie <michael.christie@oracle.com>,
	Dmitry Bogdanov <d.bogdanov@yadro.com>,
	target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: [PATCH v3 1/2] scsi: target: iscsi: Fix leak of a Text command rejected for invalid SendTargets
Date: Fri,  4 Dec 2026 13:43:08 -0500
Message-ID: <20261204184309.70952-2-bugs@stellman-greene.com>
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

iscsit_process_text_cmd() rejects an invalid SendTargets value with
iscsit_reject_cmd(), which doesn't add the new Text command to the
connection's command list, so the command and its Reject header leak:
ten immediate SendTargets=Bogus requests left 20 unreferenced objects
in kmemleak.

Use iscsit_add_reject_cmd() for a new command (TTT 0xffffffff), so it's
listed and freed.

The leak was found by the Sashiko review of v1:
https://sashiko.dev/#/patchset/20261130063456.58615-1-bugs@stellman-greene.com?part=1
The fix and this changelog were drafted with OpenAI GPT-6 (Codex),
Claude Opus 5.5 and Claude Sonnet 5.5 and reviewed by me.

Fixes: 9864ca9d27f7 ("iscsi-target: Move sendtargets parsing into iscsit_process_text_cmd")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
v3: no change.
v2: https://lore.kernel.org/r/20261204054735.45435-2-bugs@stellman-greene.com/
v1: https://lore.kernel.org/r/20261130063456.58615-1-bugs@stellman-greene.com/

Tested on v7.4-rc5 (fe6ff8d5d675) in arm64 QEMU with KASAN and
kmemleak: after ten immediate SendTargets=Bogus requests, the second
scan found 20 objects without this patch and none with it.
A reproducer is available on request.

 drivers/target/iscsi/iscsi_target.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/target/iscsi/iscsi_target.c b/drivers/target/iscsi/iscsi_target.c
index 2b4956f46c13..7bf4a3b0998f 100644
--- a/drivers/target/iscsi/iscsi_target.c
+++ b/drivers/target/iscsi/iscsi_target.c
@@ -2226,6 +2226,9 @@ iscsit_process_text_cmd(struct iscsit_conn *conn, struct iscsit_cmd *cmd,
 	return iscsit_execute_cmd(cmd, 0);
 
 reject:
+	if (hdr->ttt == cpu_to_be32(0xffffffff))
+		return iscsit_add_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
+					     (unsigned char *)hdr);
 	return iscsit_reject_cmd(cmd, ISCSI_REASON_PROTOCOL_ERROR,
 				 (unsigned char *)hdr);
 }
-- 
2.53.0

