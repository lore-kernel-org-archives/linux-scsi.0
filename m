Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436225;
	b=zbXxNkPWZm73uYFnnroS/UQ/ZQkzOJrOHIAdeNXUUGOA44aBt3CcSQFie4d48gUMueKS
	 I3dJ97QQmEiO8tfp1c6npVBhaB0PmdkGf6byRRZCIUC9tDa+QQ32pzxp4JYfR8gKTLja7
	 WaFSfVsTfcVDGnsFq4rspH4IkEqTJUmoRE8fuIiIIsckNRvW+W4s8aGEODtf+K+vGu6Rf
	 S7wYOcxSpo1bijRIB/BeuMdbPAn527jec7C0BTZGF2/Pd8kTV3/+yyc23f+K+miB+6PZT
	 EujJjlbr1rnH2wugjEF8rgqaKKcy6vNgtUPcwCcQr7SsLO11+ZXVAL3GaGwWA9Ic/zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
	b=PC3oGgHOKGlXEAm770X2HVDxlJL3ZUF3NUkXvvQjP8wl2EVGG26z3IXywGwj4oe/+1dT
	 nwx2O8EBBs9cxZvpxN04rW06gBb6/fHbbbqJxnJSdz1RGyT3Dun6a7BbcfQvOQoV6l4D+
	 oLKwuYm0O9kz3JQBzBClewmTymAk46kveR7ile3PLzPEOUEM8+K164GFU/BdAhArmUtcr
	 l7aXnAX5fCwOX34SUo1X0cQXzWP0Vurmf/EstG9H4Jpl9g/bluqhT0jr57opfZ9q+sdGe
	 MsEeCj8OjkjC/N1JfFFT+HrhMBCcm8JLV3heU8B48RpYcLhin0C4p43Um/ECqckcG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plQhWOL3;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 251F0606A68C
	for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 15:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 251F0606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=plQhWOL3
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ccca948203aso1049812a12.3
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 07:50:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797436224; x=1798041024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
        b=plQhWOL3/ehwkjHXXI1QsyNKzy3YAxvl18RauWEF6Q2k+r160cLZ7ePNSvNxW0L0jC
         FRzxUNK0uB7+ZIEWGAd1JhyLW86AtnU9l56qrfvTtKMaf/z/p+hCla/1DdESriEwxkVo
         8MqFjZ3qEBetHq+6RHorEMrghmYQyznPlVcc3u1Hlp9ZFpf/Lfj/pY9CfZAelxmi6P/a
         /xaOtt16ZWjrqRiiCAYz3OmeGEAxhZS9zmK5CQCa5wZGiJ1w3T6vJ8sz60w8+MXRw62v
         veK/tZP8Ee4YVqNIKXGrdiyt25U+uKE8aZ8iTaXyTv3a+RMlJTauPyh9mzgPq6LuZbBW
         Y6MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436224; x=1798041024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXRphhRCg5+XjwxmCRtytXJ0ICL3XAAmF1f4C362+pE=;
        b=FoJqXvVG2ryubkmgwXHbSlSXWRwqEYAx10Be+UgQL7aUpD9C6oUItjd64dtbJm5cXP
         EvB3swFsOkBsudTZvbgAsWDDV5Dz6A4eNoNKPbVX6JnAeuRHst59LAFtnj1IROULUfIt
         7EGrNPtx2uM6DSMT1lqj8cvfWHmJKTcD4/KRUZzzDGq6FsSZobOc342u8ylw+9sYLKG5
         z0uldyDJXXy/L/jbR8wyHa/Kmt8Z9OiG7P1ArT3+UmPRezfQXVYLL70I1jvWtLKJpe7U
         4BKCabxP9Dgqw5ja/TDJvv+yWg+vgUV2rtCGSQl/YuH+dRtYZzyJzmX7/amXeBsxIHzG
         1BOQ==
X-Gm-Message-State: AB4q+uGvJFkmH01UO+nTcvBI6Cqxfgag1JiXVULd7zyKcL1RXabHTa9n
	1etL6xRO2LSCi0vahsI7ikGD5Ge+5mezKQExuEFsDpFDwBctUZUtSO9i
X-Gm-Gg: AZFdTZebL/McLzu5jD21ddFaHloHRZcwXZqSRkZvmrvo/AmQ+zRQCtY+ZSE2s76IN1i
	ScRB6j4H1mPwO8oGh2frB4xSsJg8WtSZ3M5sZbWqi8uflf6Sp0qDPGx8CmoDcRjQrknBqOmbRzn
	5Tc/uyEzYu6x3z1nB9xACehhaowF8LI4i9LUe2xOZhPO6er8UtXpDUvwlQorNvz06XB6X1WXffH
	LLGCRfZaxHMezMwqgi1VvaPlcAIGa+Gs77zJIDKa7mzAHQKNTxou+AuWiAt6IKi6Ato/euLLuLz
	01a8ErvIVRHOd4MgJNdFcxhZk+wGYM3k68DwI2aJSvCyFC0RDQrEItXiWEO3SbNG7P+NnJFZChm
	OyMFgWxgf4fPkI4S2bhQbgJHKnGjgzeMdN95bgTsvAJUdUf5vGaP1bPEV/p6MqGwXi9+CdxQXtJ
	WuGGNaetS3qe37HuLnoagrhy5rZABAmIO2HOMxffM1ZPWOEU39kaiVGGRHkQUfC6PVoTz+xj8gt
	JefeHm0XzoydYJ/jSQFwkL0083BU+q2mulE+U1uA6yupT/dPX3bNQ4sM5VB6Yo3xes+MBujz6tV
	xqAGjI6VrgNC3JFvkBinYDqYkRRE1AzY17m3S49rrJTTZ1yquyL5dupxF7JA4/zHt07mwUQwICS
	O1Bha5HwU2D2WcJY1PyGw3Donv0rK1VerCgzffbWXtI0LarQSfCjWP7CqofKEyO4LR5qnrXRoJ3
	KC8bDmuJusopNXOe6NuYfek9WwBYhygrP8G6O8Ok5Yfpk7Vs2y9gDuvFac8XqzLm2ln+pdcDm2d
	A4D5dCXJV1bMtnqezhwsKJ78FwYw1bukp4cjUEq38ZxAQ3G0QKmiw8Y
X-Received: by 2002:a05:6a20:7f9b:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-428307f1c36mr3201382637.37.1797436224356;
        Wed, 16 Dec 2026 07:50:24 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm3318918a12.5.2026.12.16.07.50.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:50:24 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Thu, 17 Dec 2026 02:50:08 +1100
Message-ID: <20261216155009.93582-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
References: <20261216155009.93582-1-sujaltuladhar1231@gmail.com>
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

A LUN that is mapped read-only (write_protect in the ACL, or
demo_mode_write_protect, which is the default for demo mode) is
protected only by the check in transport_lookup_cmd_lun(). That check
looks at the data direction the fabric gives the command, not at the
CDB, and only fails commands that carry a data-out buffer.

An initiator can send WRITE SAME with the iSCSI READ bit set instead of
the WRITE bit. The command then gets a zeroed data-in buffer of one
block, passes the check, and sbc_setup_write_same() and the backends
write that block over the whole range. With the UNMAP bit set the
command needs no buffer at all, so a WRITE SAME with no data transfer
discards the range on devices with emulate_tpws enabled. In both cases
a read-only initiator changes data on the LUN. On a fileio LUN mapped
with write_protect=1, WRITE(16) fails with DATA PROTECT / WRITE
PROTECTED as expected, while WRITE SAME(16) with the READ bit set
returns GOOD and zeroes the blocks.

WRITE SAME always transfers one logical block, since NDOB is not
supported. Fail it unless it comes with a data-out buffer.

The problem was found with Claude, an AI coding assistant, while
testing commands sent with an unexpected data direction. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
and WRITE SAME with UNMAP and no data (emulate_tpws=1), now fail and the
data is unchanged. WRITE SAME with a data-out buffer, with and without
UNMAP, still works on a read-write LUN. I can send the reproducer
off-list.

 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d3..ec7da901f 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -287,6 +287,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 	unsigned int sectors = sbc_get_write_same_sectors(cmd);
 	sense_reason_t ret;
 
+	/*
+	 * WRITE SAME always transfers one logical block (NDOB is not
+	 * supported). Without a data-out buffer the write protection check
+	 * in transport_lookup_cmd_lun() would not apply to it.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	if ((flags & 0x04) || (flags & 0x02)) {
 		pr_err("WRITE_SAME PBDATA and LBDATA"
 			" bits not supported for Block Discard"
-- 
2.47.3

