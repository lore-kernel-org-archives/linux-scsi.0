Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.30.148.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463394;
	b=EwcRH6ogTlTI8doGNivCMPE96aB5/fIEzUtQNeTaKwT7x8gLM5XiwpeyZnt+GLZsJGDX
	 EcJQ+bu1Yo67OxoPua9tD2HuDMNvT0/qY6m2E6aDrdxxAc2t5ul100ei26l6zyZtNv8/r
	 d7LpwrQePf8UqPcL+PNThXLzqv2+w1skyO1HJcEFAAwbFxRrgUhVXJL1tt9nVMiX65Uua
	 FNGerMkV6VCJxiolBEHURZ4W4mkUr/FuDR6+pSktQuhXMF52WWKG7LUWPPsNTtkELwPe0
	 nhRayF8cRiL9fB4ASRyNU8KwfNfHwB3sq3TU/d61K2I4VlJaoYz6UY84+C9q/+iFQNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463394;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Zmail-TransId:X-Mailer:Message-ID:Date:Mime-Version:From:To:Cc:
	 Subject:Content-Type:X-MAIL:X-TLS:X-ENVELOPE-SENDER:X-SOURCE-IP:
	 X-CLEAN:X-Fangmail-Anti-Spam-Filtered:X-Fangmail-MID-QID;
	bh=LdOSLodph5xHy7JoQomGndO7rSpfhPeU367tb3aOfIc=;
	b=w6mWrswrD3naJZHoYYQFJuEF3lcLTPv84+n21U7A6s7KGilg9PLT1BX5qQTnKymWTt/N
	 Fva9tVNWbgu6Q5MA+cx9EqK4/+iHzEQvpEzbwA3TJiz7wKn03KphlW1LdUrJRN5AYK9L2
	 ZHfcRP6rcE8HJ4jXnXOHqjxfG897MadonCW4hZZE9tAZkmaT8igtfwli66cMAi767wtwh
	 0ODQ0/9p7eprtsNrSVV5iHSWq7RZS7wq3clfn+rR6Cu/vkKxKCpDioECX/8A9Xp8CygI9
	 o9VRbx8ONmXPGDTAS3CJGY0urkhfcMxWoKjUr8NcX4f1wbym0JZrTuQq+yHaJWCy7ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=zte.com.cn;
	spf=pass smtp.mailfrom=zte.com.cn;
	dkim=pass header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=U5JEoDXB;
	arc=none smtp.remote-ip=160.30.148.34
Received: from mxhk.zte.com.cn (mxhk.zte.com.cn [160.30.148.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AF1C606A31F;
	Mon, 28 Dec 2026 13:09:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AF1C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=zte.com.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=zte.com.cn header.i=@zte.com.cn header.a=rsa-sha256 header.s=z202610 header.b=U5JEoDXB
Received: from mse-fl1.zte.com.cn (unknown [10.5.228.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mxhk.zte.com.cn (FangMail) with ESMTPS id 4jycBR0rFyz5BNS0;
	Mon, 28 Dec 2026 21:09:51 +0800 (CST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=zte.com.cn;
	s=z202610; t=1798463391;
	bh=AgJCuetMMBGWzIzH5MUpDdJIr81yL/cl3QVFumzkezQ=;
	h=Date:From:To:Cc:Subject;
	b=U5JEoDXBfqjAUxzmo/9XVm0KK+SCbfN5+y5nuNEn3W2D7npJGLpQGmplXRGOFq7lz
	 P6am7ZwxlgavraxPl+SrQqtX8uRAa6+dHWMecSEBkjoJ7deR2ivAzSAK3QojGKueHd
	 4Ain2vDbnNDbLs5tjmbUFa69qwILY5KJSgXa6iZMjndDMZPxg4vwQJlBTW0TrxbFIS
	 S46Zer1KuT7rvGZVdSNAgLEMIfBweKI7VK1cbrMg2WH9CeJNJLmlJYxu7lLR/A5Bsb
	 7JhiWEz2XQ0NwLgQ0r/FonJGn0RiBREsI5PI7KyRSzZHtmdg0ip7NPx6Ncone2A1C6
	 tnCiUBdrj4SpA==
Received: from xaxapp02.zte.com.cn ([10.88.97.241])
	by mse-fl1.zte.com.cn with SMTP id 6BSD9gR5006930;
	Mon, 28 Dec 2026 21:09:42 +0800 (+08)
	(envelope-from shao.mingyin@zte.com.cn)
Received: from mapi (xaxapp04[null])
	by mapi (Zmail) with MAPI id mid32;
	Mon, 28 Dec 2026 21:09:45 +0800 (CST)
X-Zmail-TransId: 2afb6b325f991f5-c2ccd
X-Mailer: Zmail v1.0
Message-ID: <20261228210945920wcnXS_d-BUw357PA33c9l@zte.com.cn>
Date: Mon, 28 Dec 2026 21:09:45 +0800 (CST)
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
Subject: =?UTF-8?B?W1BBVENIXSBzY3NpOiB0YXJnZXQ6IGNvcmU6IHJlcG9ydCB1bml0IGF0dGVudGlvbiBpbiBub24tY2xlYXIgbW9kZQ==?=
Content-Type: text/plain;
	charset="UTF-8"
X-MAIL:mse-fl1.zte.com.cn 6BSD9gR5006930
X-TLS: YES
X-ENVELOPE-SENDER: shao.mingyin@zte.com.cn
X-SOURCE-IP: 10.5.228.132 unknown Mon, 28 Dec 2026 21:09:51 +0800
X-CLEAN: YES
X-Fangmail-Anti-Spam-Filtered: true
X-Fangmail-MID-QID: 6B325F9F.000/4jycBR0rFyz5BNS0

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

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
---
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
 1 file changed, 1 insertion(+), 0 deletions(-)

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

base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
-- 
2.43.0
