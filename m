Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798245599;
	b=FUSmAEQHVbyhnTgS2iQIrLgqwcR8y9zjX8D6saqaHFIGtSa+sGHor1Enip8iinEjuBX9
	 dsUhdwN+PYcSPHb5lw/6MeuzIWDixHKLrW+MhHWM/rP25mfCHv8cEYoAgZygA/O8/u/oo
	 0XOLhM6EADy5wKlgkl+sQlJZ0igCwwp5X3EsAVyBiycrwOp/pyqJIhEQt4HdaMahX58TS
	 pVSNpdsf/4m3ULcr5W19unlz08aXUJI03tegqzoNIKv8fsP6bW8hmAxC8Rv854woOL4u6
	 /4hoUo9+HtBoFpJpiuTMg2Myfjj8a2qRh6EZsB0b4DOXw0Nsfhbr9O65ROj3eAPF5lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798245599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
	b=sVOixRdMi/VdqwOIwBx41EDIEqosF9S+XUBGQHnnLW5VQtj7bTZ0ejZasEhJNS7mzd2T
	 1V6SxcxWcbMkSbhJoBVeP+KTEjGj+wl5ADFskoTAGcWFGkU7TSDrjeV4J+proucNDA5vn
	 +5tf4lIH93nLZwGsZh6YQ7EUccdfqqCtO8iNQui4q0CtW3Py9dTvdsE0ddFgKlSxYlyT2
	 kL6pbOVcrdZqC+e9YRtjN2RF5k0UBKGfPKpV2DACfDlwI4r4CDJF/L/LjdF8WHZd9ucr5
	 /gIw0ayrHpJZJ9ThLkMMmVDIByqJRvkeoDXmfAKQSFaeIwXeGlbCTyAIH3Nk9rVMPmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 315A4606A32C
	for <linux-scsi@vger.kernel.org>; Sat, 26 Dec 2026 00:39:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 315A4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XjgWnQHZ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-15ea896ddc8so4479601c88.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 16:39:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798245598; x=1798850398; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=XjgWnQHZEUzwNLvb8w/00pdatRjlaoJMkJnZHpYFSyIZ5oHujJEd4ZfjBYIm1/+jLb
         bIFxwmT61S8ibC0QENk3OoyvSReV/LUP+Pa5905wKzmNbyy49yQNr4SpEAXM8gbXujuJ
         f13NjbcLAdm0q9KJ3o49LrWn8jiLcjgonjKrk5isSUQvzQQpcpSfagKQy0NxbQ4kLX2E
         huHYdD4kRnoX3wTcTO730WazpKD3/BSu6i7xZ69Z6mWb8j7fzzc1V9Q2e2FnkI0XWqZb
         du7rQPr+khJUDreCj6YL7H/N6nUNp/7VCqySt5dXgNcHvu2Y6+1R4OqxYW0iS5xTg73Q
         jNPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798245598; x=1798850398;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYiQK6uZ0krWB0HeVnmxvro9rMwD8+U9oikwZP2yaAg=;
        b=uf7db2DX90053Ne9pD/Zoeof3Xim1cV1p2mTaoSxkXjI1MqtHumz6d4EXZfZxasAaH
         VQ/iLhyRfJn+E+te8lw+mfqxtn9ABGGIYaBon9DZQFcgPtwFDuwy7Mt6ECrctyEZAstH
         l4LFYud3dO4aN3CKN6df+AoqzJjoFkJ+1daZ2iBJBvbT4IQKNgbxAEVLEeC7VzYsHIRI
         xmtC9xuoANnygP8loMhDtnXYAzTp3EGT97Vpp4Il2SY8WqfxwDJ/GD3YyeSUjuokaw/g
         NhA3k7SW4ACuEF1Pyxg1doUvHaLBlTF1D5OxoutXYtyhBzzFV3lgwMNpK9QwfSklIrIu
         ytuA==
X-Forwarded-Encrypted: i=1; AL+hErGbHzsfqDPYKByEt3uk2AaRk0uo/0n7Cgmyi6D9xeT9jU3xkssYTiKqJ/qae2c6UkYpdjJuOaviMJVY@vger.kernel.org
X-Gm-Message-State: AB4q+uEvOnv1Ycc6/VM4E4Y/lYQPkKYEyo44sn+LOJse91aw/AptRsPI
	XKrXHHQGcvCvZ2Ek5ULr4Zhn6UKtdLy9SBUBk2W9ZMYvtKWiE6iPvGb6
X-Gm-Gg: AZFdTZfmJMquGFgQg10h7aykKLkQXui/7iXFLbAhOONpc9+iu0VpbmttY9e8Jv7y0x/
	CXkNiun29qVHtQdZ4654Vn0PLabVZtZGo+PHK+AX/gTobCguJK0RlT57ZSvDUg179rt6ACH500d
	7/uNH/BahAen4oK6LjDyARWLV57ewPbrSPfH09Y8+5DzKMMiaiyVDlT2pUU7wpcUWtgN3bJeSmU
	BjLol/lv7R5yOuInF/mKJgdP44qyng6YglKOTscE7bHAgcirkbPdMiNHD5kbJ4cvtJilX3uOYit
	6tN1JBUq7p790UzWOtsBHYrpPDShCqXMo/UqefBt4bZeagYCB9gk/hfFXr+hBLFMRDiUhlsfUKh
	UD7FcigRpIYX2a9wbknOLgTQzbvl8aUlETiHh/SpplXciXOivX5xSN1t2MKfbymRQI16ni86xQ3
	D3CB0w7p6RBalbMvd8DsM/DCUZEc+j8wwXojI/liZmXAAMxiBYOBiCj36hbxLnMnDOM7KDW0Vj7
	PFp3oPG+28NPJnQuGbID9tedwVmjce+YygN/Qs1r7viXUzBZtHUSg2V9GG8C82ywI/22sUPzSrq
	oR0ESJjrWEn7aelW171CVee03IkgZjcutNh4L+gbbu296nqrQY+D81W50hS1sdUs/+K9pxlBQvH
	1ClpdayCJjllJLdqcsg==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr12012474c88.13.1798245598184;
        Fri, 25 Dec 2026 16:39:58 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm61708765c88.14.2026.12.25.16.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:39:57 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 3/4] scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
Date: Fri, 25 Dec 2026 21:38:20 -0300
Message-ID: <87b215a3-a769-4fc6-8c6e-d4eb85413c55@gmail.com>
In-Reply-To: <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
References: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com> <7a36a63f-cdf0-4453-9243-0214b6a0b8fd@gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

core_scsi3_pr_seq_non_holder() leaves VERIFY and START STOP UNIT to its
data direction fallback, which lets Write Exclusive non-holders issue
only DMA_FROM_DEVICE commands. Both are normally sent without data, so a
registered non-holder gets RESERVATION CONFLICT for them under Write
Exclusive, and now that the fallback treats unregistered non-holders the
same way, so does an unregistered one.

The table of SBC commands allowed in the presence of reservations
(T10/98-164r1, Table 3) allows VERIFY under Write Exclusive like READ,
and START STOP UNIT with START=1 and POWER CONDITION 0h under every
reservation type. Linux sd, for instance, sends the latter when it spins
up a disk. Commit 1ecc75869226 ("target: Allow Write Exclusive
non-reservation holders to READ") let registrants read under Write
Exclusive, but by data direction, which does not cover these.

List the commands explicitly, for the backends that use the SBC
emulation: it completes VERIFY without reading the medium and accepts
START STOP UNIT only with START=1, IMMED=1 and no load or eject. A
passthrough backend (TCMU) may use the opcodes for something else, such
as LOAD UNLOAD on a tape drive, so its commands keep going through the
fallback. Other no-data commands stay refused: the same table lets
non-holders issue SYNCHRONIZE CACHE and SEEK only under the Registrants
Only types.

Reproduced on an iSCSI fileio LUN, initiator A holding a Write Exclusive
reservation: VERIFY(10) and START STOP UNIT (START=1, IMMED=1) from
initiator B return RESERVATION CONFLICT whether B is registered or not.
With this patch they return GOOD in both cases, and START STOP UNIT with
START=0 still conflicts.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
---
 drivers/target/target_core_pr.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/target/target_core_pr.c b/drivers/target/target_core_pr.c
index 0d8452a2f8..27885d0a2b 100644
--- a/drivers/target/target_core_pr.c
+++ b/drivers/target/target_core_pr.c
@@ -470,6 +470,25 @@ static int core_scsi3_pr_seq_non_holder(struct se_cmd *cmd, u32 pr_reg_type,
 	case TEST_UNIT_READY:
 		ret = (legacy) ? 1 : 0; /* Conflict for legacy */
 		break;
+	case START_STOP:
+	case VERIFY:
+	case VERIFY_16:
+		/*
+		 * Decide these only for the SBC emulation, which completes
+		 * VERIFY without touching the medium and START STOP UNIT only
+		 * with START=1 and POWER CONDITION 0h.  A passthrough backend
+		 * may give the opcodes another meaning (LOAD UNLOAD on a tape
+		 * drive), so leave them to the checks below there.
+		 */
+		if (cmd->se_dev->transport_flags & TRANSPORT_FLAG_PASSTHROUGH) {
+			other_cdb = 1;
+			break;
+		}
+		if (cdb[0] == START_STOP)
+			ret = ((cdb[4] & 0xf1) == 0x01) ? 0 : 1;
+		else
+			ret = (we) ? 0 : 1; /* Allowed Write Exclusive */
+		break;
 	case MAINTENANCE_IN:
 		switch (cdb[1] & 0x1f) {
 		case MI_MANAGEMENT_PROTOCOL_IN:
-- 
2.55.0

