Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595425;
	b=mXVz/iOUvaS56BiH/8hm3y7eMktffRl7IIVwvo0aKY5+xhOdGduNzGosJjyjj0iAFWyc
	 Hen3UUtbCietr/fQlvAHlW5AupR5HOz8Uop2bQheP8NHc3T6aJs3QUFYUWjjBXB37Rgzd
	 zVTuZB5MJi7wyj3MBiXyl7FA/q/32QEMzUhsRnLaz44MOOirRo7hfxiTKMaN4Gvlfiu8r
	 AnPEcf/XcEtPX4wuaoQX8s80bO9+PNa0JFE2w66/cLSVlK/thCCaxArLpu9yxEiYA3cWq
	 pPtSsNRQe9DfcmpqDLPzYKH8E1rzU9RT/lobc8hh0VP3TJXiXewSSbgvXp9tXALYv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
	b=VL7fQDzFfI1zasIIe0wek5Fsi2FI9ypRzHkHZJrBttF9ck0LGIeM19mRDWgy66ia5wbT
	 xsjVgtv9BcUAhmLkOvsw1AfLZAOmRk/B0vX7J9gIWkzDoRaAEpFhd58NHj3Ot0hivRTuA
	 WwiufLhuOBjZO9yi3QoUwFojGXvROWS7xYWX+7odSuOgFgqPxG00iIoWe6p6C/T4F236T
	 rEhtovEScMLixmFvVl9fPyTrmrj93PVUYg3e2yeqHWICxBpnknm8ksz7KNDvG2zpMUjKs
	 rqgO5QA55crCjOlbI1hGLqd69XTFdmYSEd+6Buwcgn1ClYEnk/h7v9HmY8/BbScB8kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV0s+ThO;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EED2606A32E
	for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 12:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EED2606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zV0s+ThO
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f22638ba4dso680481b3a.2
        for <linux-scsi@vger.kernel.org>; Fri, 18 Dec 2026 04:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595424; x=1798200224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
        b=zV0s+ThOjGagiqSXNToQPQEC0W4kd2QENCXH8ukvvHFyRqjor2m5rBbLFPE1WiCRrO
         T+lBWz5Hq+lMBcFEn0TdnP7eRFmQclnmZwKsxdyNYKKFRxK6bv9CqCRb+GROSifTtSk0
         FG7+zb9bHrmnU49ozHEYWbQcbfjKtFCNYk2KoD89F3+itxWDiPs38PRS9S4hVKjlmQ8J
         l9YP3h6u5eldN27w11lhrhsOuYwjXZUwXELRShPoeoGECb9TTrPPBUZ6R4T6DUbKLI8H
         S0OuwQGpH+AYj8VPKdgOIhwKA54qaWyqJYP/ZbGgIo+Etw8JD07cqhB/JwQPgia4XPkx
         Giig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595424; x=1798200224;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qtKRMTxpxh+jrHmDsrewyliunl7a7s72I3Jm0uanFBU=;
        b=t9xUqCN7fUpFrnil3YQ8vVcbWws33F0ZG+7+sCS26psPUiartl4FNxdwX9r4ydMm6p
         r4Z6vUNLxXpxjbb4XcfUJSiVN1cgEMyrvO3aCZVskkum7rUMPchR3oJq6kqSvMZORJ67
         0gkDlRyOArdD+A7YwMxNJ1a5YXgtmQVWsdfgEeYCdGdP/GAz02ZPvIe8GFAB+vG5DyqW
         YVprVMcJ4ors+c/vMsvD9w7W5rDmY/08Nz7OAukxWv/9XISSq8OuQ3p2oVY6rxHeLptt
         SncPCo7QEo4p08X0waW1hh7Qe3PYpEGKzhHFlmmAn+CS4ziTmbFSkIfrKJnj4x2Qztco
         fNHg==
X-Gm-Message-State: AB4q+uGaQxptSl+vxE6dbobKSM5jNPxi+SNUUamAxkGSRUptX3n4LXl8
	fC944jXRuFk/B/s+HOa0RTZN4nlysBpcHJwg6RerXuEJe1qR4VzR2sYhukmcTvpK
X-Gm-Gg: AZFdTZdZWS568/AIoAWU2RU833ZrUdCKuD9EEaisGo0Np/djZ8EmATCEPA9H9hmUp6g
	l+7meAAbpvXeyyN6RU95I+ewjtfU8HQZNSiC3Mc7Zx5WuxcRBZvz6EkTppXN/ihCxjU0iaCmyPR
	wNYRB8gMSPS1LWwMCJil5F2Gf4RTlv2iNTJa0lCKkKh7F6HU+yVVGdd5tg7rqsl+JU2hvVJf5gW
	fp+6r9Bdmweojn7cxDWT4JxkvTo9hNCijpa+MA5f6h4QcwEAUvhK/X9fvaTbEqn4Oe+h+cp5HO0
	KmIraUxoSM8bXt4lFMQXWORx8BQcWn94Qy9nyVp6oopy5BHw1WO02nFbIFPsYQFmRcN1xUCOQid
	XpY7WhvZIjpvkfzekfpWhl6+QxTWT+TUSRY4mXAo0OBStFn8NGO/Oyk0vWdFJuR+UN/wrN1dQVB
	o29ld5myC9s6+d7w4cUl4aoiX4+jkC+Yn4mu8k6PlYCsU/776K92cRzydBsFAe5brOtm95E3dxZ
	KmLTCpLJJtjgZ042oyHRr1bwRJ0YK88sxcTm8EHsf2bCZ8rc8HCfDPFN0BHwbECeEasmtkv3jRd
	+SYDmg3zLt9JntqkvKvGV5pk5DjpteZXxhRRK4VEW+DLSWrMBsSfkDkPPpmtsjQ9BrQZAR8ZyLi
	1/xq6tRyM2kVPCNVsBl9ZLGlfxU8R/AT2OFV/b7Q7+3weLdzcqMMI9Pu4l3D2cCj34AsP6qkaMv
	/5Hs21OVmQxl+aAuY9T4jRPbSVd9jvIw+x+LvYWJzyfNN4BAPGBaxQHLZ08uDQycsR
X-Received: by 2002:a05:6a00:94e2:b0:8df:a2ac:69d1 with SMTP id d2e1a72fcca58-8f211bdda91mr4113578b3a.33.1797595424291;
        Fri, 18 Dec 2026 04:03:44 -0800 (PST)
Received: from end ([113.199.229.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f235d4015csm1376791b3a.36.2026.12.18.04.03.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:03:44 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v3 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Fri, 18 Dec 2026 23:03:33 +1100
Message-ID: <20261218120334.45074-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
References: <20261218120334.45074-1-sujaltuladhar1231@gmail.com>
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

NDOB is not supported, so WRITE SAME always transfers one logical block.
After the existing NDOB check, fail it unless it comes with a data-out
buffer.

The problem was found with Claude, an AI coding assistant, while
testing commands sent with an unexpected data direction. It also helped
write the fix and this changelog.

Fixes: c66ac9db8d4a ("[SCSI] target: Add LIO target core v4.0.0-rc6")
Cc: stable@vger.kernel.org
Signed-off-by: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
---
v3: No changes.

v2: Check the data direction after the NDOB check, so WRITE SAME with
NDOB=1 still fails with INVALID FIELD IN CDB (Sashiko review of v1).

Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
without data, and with UNMAP and no data (emulate_tpws=1) now fails and
the data is unchanged. WRITE SAME(10), (16) and (32) with a data-out
buffer, with and without UNMAP, still work, and NDOB and ANCHOR still
fail with INVALID FIELD IN CDB. I can send the reproducer off-list.

v2: https://lore.kernel.org/r/20261217013904.30066-2-sujaltuladhar1231@gmail.com
v1: https://lore.kernel.org/r/20261216155009.93582-2-sujaltuladhar1231@gmail.com

 drivers/target/target_core_sbc.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/target/target_core_sbc.c b/drivers/target/target_core_sbc.c
index d50be66d32b9..48a9d98ab710 100644
--- a/drivers/target/target_core_sbc.c
+++ b/drivers/target/target_core_sbc.c
@@ -319,6 +319,14 @@ sbc_setup_write_same(struct se_cmd *cmd, unsigned char flags,
 		return TCM_INVALID_CDB_FIELD;
 	}
 
+	/*
+	 * Without NDOB, WRITE SAME always transfers one logical block. If it
+	 * comes without a data-out buffer, the write protection check in
+	 * transport_lookup_cmd_lun() did not apply to it.
+	 */
+	if (cmd->data_direction != DMA_TO_DEVICE)
+		return TCM_INVALID_FIELD_IN_COMMAND_IU;
+
 	/*
 	 * Special case for WRITE_SAME w/ UNMAP=1 that ends up getting
 	 * translated into block discard requests within backend code.
-- 
2.54.0 (Apple Git-157)

