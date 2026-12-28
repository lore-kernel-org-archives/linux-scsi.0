Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.35
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798465984;
	b=SD3D5YKqfALLOaNJSuBbOiqZRW8yBA+SAG6Sc2vyAupfI9WfYm/NFtOB6lMl/z28ftdQ
	 /jqC09uE5wV4M4XNZnSgTWGZ/gd2Enly5dW9wVL4UyODjKL0BWng6S+IG0keI7SSLLY9e
	 ePC6o4Ur8J5OFtChyTweuPEzqmobNuyuuYqA4o8NwxEq0MN577tv636Px6HapCTUWWTMl
	 44Is7DNRB9xxXCtCV3UJn8WLeA+kcPC0ipLMs5sED7AOi/OqsyW7rBTwnv3G6c/ZlnrOw
	 OOpcYnHTmWYZ3aADxyOcwXjynDeLXo7dD+ABvQwlrd4nasqY0MyCR5ooETyXRV2kpzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798465984;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=KQLzWUwy2cDXkJH8TBQOIKiShJwwUPmDvtNlXHppeY0=;
	b=U6VipgvTvF6iIGn++GQ4KLIciWItprc2yAlGuLw1jJDxYKI2DTqzN6e0h6RM/RGDlewK
	 nM21DGCiYTSPItj/DQMxfHTm/uLHmBVV3U81TrMevv5s32ze+w+3m3kCb6gJ4z3ZcInzM
	 s/oBC3IPo0agxpDg9bk9TyfbySxq5D37unlJfM8q8RVjEPZVF1cDtRiubXFQpUHIbqgOV
	 v8TcQyLRKx2rnFg6SsIWmZoR6X8QS4bOEl7g/1ma8N/3yzlzzmLde+ib2PNE09ile85g2
	 Zyhb16A5aKYglk7wxs3crtmv+TcKBnJV3ldKSXXQWpylY/1lbuiwjOYMYgRdvYSBClg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b="Evv/5uMW";
	arc=none smtp.remote-ip=160.30.148.35
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 801D5606A682;
	Mon, 28 Dec 2026 13:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 801D5606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=Evv/5uMW
Received: from mxct.zte.com.cn (unknown [192.168.251.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jyd8G10v0z8XrrZ;
	Mon, 28 Dec 2026 21:53:02 +0800 (CST)
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxct.zte.com.cn (FangMail) with ESMTPS id 4jyd874nZGz5B7RN;
	Mon, 28 Dec 2026 21:52:55 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798465975;
	bh=dlrBWN5Rg42nszAa12GoEb+OZJYOuFSdNJucZZTb2dE=;
	h=Date:From:To:Cc:Subject;
	b=Evv/5uMWO96NRgN3oX+Sdv9ijHtteEO/7J/8m7JUEbzjcA88XXEW+YNOvSBBVy5J3
	 6VNNDLNeY2niUGW0eUGQyvXmcRe7+tCdxCagjlVbH6CdPNpDMuHa1IwfF9EgKdHysG
	 OZsAL9q1KSAJdWcZcUPFd51TLkJU/FnkRdca4wL09iE5PgMWgc41UycQp0OkqymSAj
	 AJI4kfaEtItvVAyY4W5AJlNVMYnbqStfOC7zxnt/Br7KTpHxIgW+7Ziy0HJKE/RCDV
	 3KxTPQMabelWiu7epEDq+Ts+1EFyLTpCg85pNiQ5AzT8PfIUv6jpo7+w0nu+kbkHPY
	 PYGjPb+DFmkqg==
Received: from xaxapp01.zte.com.cn ([10.88.99.176])
	by mse-fl1.zte.com.cn with SMTP id 6BSDqoxf029012;
	Mon, 28 Dec 2026 21:52:50 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 21:52:53 +0800 (CST)
X-Zmail-TransId: 2afb6b3269b5fcf-fba6f
X-Mailer: Zmail v1.0
Message-ID: <20261228215253432BuzjLVId7ebmFuW8n9wn9@zte.com.cn>
Date: Mon, 28 Dec 2026 21:52:53 +0800 (CST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
From: <shao.mingyin@zte.com.cn>
To: <mkp@kernel.org>, <linux-scsi@vger.kernel.org>,
        <target-devel@vger.kernel.org>
Cc: <James.Bottomley@HansenPartnership.com>, <linux-kernel@vger.kernel.org>
Subject: =?UTF-8?B?W1BBVENIIHYyXSBzY3NpOiB0YXJnZXQ6IGNvcmU6IHJlcG9ydCB1bml0IGF0dGVudGlvbiBpbiBub24tY2xlYXIgbW9kZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BSDqoxf029012
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 192.168.251.13 unknown Mon, 28 Dec 2026 21:53:02 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B3269BE.000/4jyd8G10v0z8XrrZ

From: Shao Mingyin <shao.mingyin@zte.com.cn>

core_scsi3_ua_for_check_condition() uses the head flag to indicate that
it reported a unit attention.  When emulate_ua_intlck_ctrl is not
TARGET_UA_INTLCK_CTRL_CLEAR, it records the highest priority unit
attention and leaves it on the list, as SPC requires, but breaks out of
the loop without clearing head.  The function therefore returns false
and translate_sense_reason() completes the command with SAM_STAT_BUSY
instead of a CHECK CONDITION carrying the unit attention.

A Linux initiator requeues commands completed with BUSY, so a retry hits
the same uncleared unit attention and gets BUSY again.  The condition is
not reported as CHECK CONDITION, and commands that hit it keep failing
until another path clears the unit attention.

Clear head in the branch that reports the unit attention without
clearing it.

Fixes: 325c1e8b248e ("scsi: target: Fix handling of removed LUNs")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
Changes in v2:
- Fix the Fixes tag: the BUSY regression was introduced by
  325c1e8b248e ("scsi: target: Fix handling of removed LUNs"), not by
  the initial LIO target import.  No code changes.

v1: https://lore.kernel.org/all/20261228210945920wcnXS_d-BUw357PA33c9l@zte.com.cn/

Tested on 7.4.0-next-20261221 (742bc5bf1c12, QEMU/TCG x86_64 guest) with
a test-only kernel hook that fills a device entry with a POWER ON unit
attention and calls core_scsi3_ua_for_check_condition() with
emulate_ua_intlck_ctrl set to both NO_CLEAR and ESTABLISH_UA.  The
unpatched kernel returns false with the unit attention still queued, so
translate_sense_reason() completes the command with BUSY; the patched
kernel returns true with the same sense code while leaving the unit
attention queued, so it completes with CHECK CONDITION:

                            unpatched              patched
  return value              false                  true
  key / ASC / ASCQ          0x6 / 0x29 / 0x00      0x6 / 0x29 / 0x00
  unit attention queued     yes                    yes

Both modes showed the same result.  The command, device, session and ACL
objects were fabricated by the hook; no real fabric or initiator was
exercised.

 drivers/target/target_core_ua.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/target/target_core_ua.c b/drivers/target/target_core_ua.c
index ea97b05d47ab..787e929a1eff 100644
--- a/drivers/target/target_core_ua.c
+++ b/drivers/target/target_core_ua.c
@@ -231,6 +231,7 @@ bool core_scsi3_ua_for_check_condition(struct se_cmd *cmd, u8 *key, u16 *code)
 		 */
 		if (!dev_ua_intlck_clear) {
 			*code = scsi_sense_code(ua->ua_asc, ua->ua_ascq);
+			head = 0;
 			break;
 		}
 		/*
-- 
2.27.0
