Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471561;
	b=Q4qoVRZ2kr2wkOWGvTif6NoqFQVIovTEPDmZSvVYRxsKkRYQPaHiWdTN2IwZQ437Kmev
	 tn/EeQpkfPf4ssV2MBiNy478yexz8BhPKHJPAMDeiODvGkgW4WpjBHWskM+No543mseQb
	 zYqWRd4xB+yuz7kHXgbA8svb2Dtf72vrsVRrdSzO6aBUykFLqIGAB5ft+vcUXwU5VY2Zm
	 pUZ7K9wTqzR4RcVPHEfdw+SBFiMU5xWszGKcWCtjY+Ej6Zndl3eiTcVjkvonyG8HWVVLM
	 0WqrPRRtLuIHwgpm49q6EFeqDLedNRxEMiK6RLtsWFfOd2qR56itltvMwtNeTq52kDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
	b=rObhDKXYi9cap6REd6LYCBI7rSsCZTEi2l0ZGb0vrNSvI2kX6KG0G45/4+8cZqiHvNNf
	 n2A3b4pB9bB9TGDjQb3vr2lHekqwkmYsHrkWlUlU19tp24y6xkT2dfnkhkwa9XYiwhMNy
	 /HiNJD6v7Cm//rGl2trq9mDnKzEmXy9zO8yHXsSzjv29xiTgqGcYORSsZscuWdLEK/CBo
	 VaV1HT1LX4bDkV2eG1gCOrJIvgfA6xIW/lzRuvUk926uf797lJw6ORhiMhNvWd6FeHdw+
	 fiPDDBfNPw4WBZeWlhMWhHj31NrnRrrqSRLhGwRPV/czGdInZkHJvedG++6XolGPiBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaikPLkO;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA854606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 17 Dec 2026 01:39:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA854606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JaikPLkO
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a2761c69fbso551934c88.0
        for <linux-scsi@vger.kernel.org>; Wed, 16 Dec 2026 17:39:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471560; x=1798076360; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
        b=JaikPLkOXVehepJxUkUsoQp2/ATwid0QVD3l4X2DKEE6uaawhX1fIi9MJavEuFkbnz
         nYrPCLYJ65rrRPqqTf2bzpTw6NnZBbGBPjoyO1+YRHRZqeOpkUgpGNjeJcVZ9ZY9uxrZ
         VoJDTTEirJ5DgweaVSkpnd9EFywG3F/nRZ7spwRmmx5+cfrTugjmT9ZP1GfbdlLlRMsE
         9gsg/xHlviqYpY+H/vVvIvrCBWwPIhhHsVYoPkVLyv5SMlBwbQ+q58vxK0W4PMqKg0tN
         VhIJDivoeumBWdYvM/UxUYmmfYSfZvKVNVcl9nA5KzYmRbcvjO9SvZ6km6aSoXgw21za
         BH1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471560; x=1798076360;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=khqGlsKUK8Vyh0i/PQckMklf69atfnNSKRb9AVcAzts=;
        b=L5Wb813E6Vc61KjBqKrqeCSymxNGSpPk4IFE27V0ojape5R9PLW/7kIkZHEeV3ij87
         n1Pn63Ho81a0QpSAOGD3OVKYh1ApTA3+XTdImYZDzf0I6YMM1q2wVss/IHizJiQvYh8b
         CZEiZFCCjh2L4cT3IBF8GOnpPeWbM+nO1km0duiM5tXCZ1HbOGp5eSmWsxMYCwzUl3Nb
         YVL6xaJ0y2KtG/0sQcxcFF1BCDiCiKc331+6E6HA8LPvx8b71RWi2jl+3nH960i+0AF4
         iz+4FSOmxlkrhWiu/Q1QryPGKICDmXjgm5CYv/MgN9WlqFapD7UnmweKevyAPksgF489
         Fzxw==
X-Gm-Message-State: AB4q+uE4lxLyu2DWyYyVb5tge+7ZEhc/6qqWHVkRspQeUzZMhcfwTJBG
	OyjV+GqnwJUu7WY7TCjiZqAnzRUg+/p9/EEShquOWrVnaxixSi3UQeBv
X-Gm-Gg: AZFdTZcL7CkWVdDQ6QAlOPZWdlC7ubdp+u201yxO+sblZNXTkDEKaECWb1TuuWdsC5r
	1SYrnt+pSs54HiAa+hbArxrdDKnw/sAi6btdxZTRzAUVmyif1XhmuWF64MoVmNUa1yPm6JJShLt
	vciH/RJSZnATYAcKPQThcAAkL3OxsdMjNc1eetI6NIVssaLlogF2FQrOZrcxbQqcM9ds2dFt1Un
	K1/RKQlRiizb3Q2ZKOzuzpw0AnDIJmCq4YfVHU5qIcbLWaNcpwk1NSM1nFKdx45cIjZnn0/y8iG
	mUNvP2O7A8ZrlfI2Qk/DnbQSXYzK/irU3n4EuW02ILa83MsJ1lTJEvzH9lqoXGLNh6phTYr8++c
	MRrnnSdIMpSPIV7arYZmG0kcJ0KkMV0BP9khgM+VHustR/q4B0/P0Xq5ttiTFD+WzlD7ic/7xhR
	9OHc7gbFIphsHqAgSH6ETFdbB6bZYonxFCucyM4SUagUlS6P3rsVDDuN7olh1M2oAbZ5Px3c021
	ufrSKC5fldEZGRw8DSvyjCHbPDAGZJ1bll1jd204aCPMbqt2rZSHVjrLu89/Qw8AEput4GpxTH7
	TcYV3I5zehrzJRZf6HAksn8Sddi5qzotuyKYngPu7WXgxtx344tcCIwuN7FP2UsPhxoJ+HeMAhy
	hPQFf8fWO8UfKqJ2S+9gLFV+GtER4BTCa+XNQryPV5b/CxRJ5QB8cPCBRkn0MBUi6ThLDeDzgGN
	IkmjrRUUrq4AIU2t65C9+7a3RQVE1M66IamkItzWHlOiJhL1mTj7lLcuwiDlw7eTBVex1qmqlnN
	vKmJcxyZKb9evjabtpmk5yda085u2vJ+/ja8KG8F+78gwolvaKVEKdn
X-Received: by 2002:a05:701a:8159:20b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1bbff490299mr274311c88.0.1797471559866;
        Wed, 16 Dec 2026 17:39:19 -0800 (PST)
Received: from end (ec2-13-237-147-153.ap-southeast-2.compute.amazonaws.com. [13.237.147.153])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b86sm14075002c88.3.2026.12.16.17.39.16
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 17:39:19 -0800 (PST)
From: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
To: "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org,
	target-devel@vger.kernel.org
Subject: [PATCH v2 2/3] scsi: target: sbc: Reject WRITE SAME without a data-out buffer
Date: Thu, 17 Dec 2026 12:39:03 +1100
Message-ID: <20261217013904.30066-2-sujaltuladhar1231@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
References: <20261217013904.30066-1-sujaltuladhar1231@gmail.com>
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
v2: Check the data direction after the NDOB check, so WRITE SAME with
NDOB=1 still fails with INVALID FIELD IN CDB (Sashiko review of v1).

Tested on v7.4-rc7 with fileio and iblock backstores, both for an ACL
with write_protect=1 and for demo mode. WRITE SAME with the READ bit,
without data, and with UNMAP and no data (emulate_tpws=1) now fails and
the data is unchanged. WRITE SAME(10), (16) and (32) with a data-out
buffer, with and without UNMAP, still work, and NDOB and ANCHOR still
fail with INVALID FIELD IN CDB. I can send the reproducer off-list.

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

