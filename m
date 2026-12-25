Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798235798;
	b=C/31B1Xx8PI7h4UpC+TxQqUYmF9SwpyzWQW4343aXLQ17TichxJyNlLIf/G60TL4Q22y
	 AF2sN+gInEow1x+Pb5LzVStzs7C6Lq2d/I0ybMDNIDVCZtNq66LaEJtvTj0IusxvEzmio
	 lVRAols6yT85dMoxW91vXrqlO3Y9wnAvh2ezse/Wlt3/B1Oe6OG42mDMrFrP0XNO/EMFd
	 9Qghq8B4g4q+IqFaf+WBAtYGeZVJESlHc43u0ovvdr/BP5V9M2wfuXdER3cRtmEnFUxfW
	 l5hRn1x79o9PMzh8fb/HpbWyDA/yLQzJid9BnGpRw/EXGi1Qu5+h2R7o5bCOaLa58vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798235798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
	b=i+649UKqIdiSFAkDd7TD/L441Vmut6STLxnlgf6v4a/QbJDPuYE92gnoWMCMur6xPiYG
	 Y2Vl5OCpM6L3zKHkp+v1dnk6ZZzICKLd1KELF8aZ7rkj5Kkw2u0Fm8FCUG8Du+Ccf+N1x
	 ql0XLyyVaggHmMpyJ7rc7dW3todTvf7Fsq9RVCRcfj9F+1x5tGuicSnHFxeNTIeO3rwU5
	 Yz9F8dZlYg1UKBcsrcfOtj3fFA3CXmsLv7+Vg08znbKHlSw45v9eyUKO7DMeLrzYkNqx5
	 Y9AWv73UTkeFomchdyJvraYDTX4EWE4UIotbzI4Qq61SyI4L2BSF8A3lqWClktB3CIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQmdl0Mk;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40D1606A31F
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 21:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E40D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQmdl0Mk
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38ab58f2d41so8594277eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 13:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798235797; x=1798840597; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
        b=WQmdl0MkTJWnd4m2xKPMhc//dGctl1EiZzjbiY2Mo1oqOmpl6ExfHySZ+R2yvhlY1t
         LjFYvhCS5q8DTK2LRP7yJNsfwxPB/9tBYudErWNggSl/TxxC+6HrniHrmq0CemEDER8J
         Q2QxcQeUwNkLdpe7VRckp3S5M2HqmVFqGTrCoKS8uDEZ8Q1tjAVGeM6Qvj4kcs7TjdY9
         hXvzgl6Thme9PiuKKkTI8d/N6BS3gKHAa2yt1kbGmE1gNWVuytDSEI+oKu5arwzUxVNK
         QNQ2BX9+bOohzd3FntZcWqIu2i86qJ8jDxPrjJzpq0JCT9WXfY6RFlVDNkiV3DgCgbnj
         GDfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798235797; x=1798840597;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3zkc8tYKATp8UtFNKVxFokMEYKviTOfrXuRrBrxyB88=;
        b=GxsbJDdAfMPlEqVTprB1PCNAkHYAWXa3nIl1TNSTvUAYV1JfuzW+jhWjk9Hz1DiW+T
         2xar8xgL9+TXmOG80/AnNldEFvPB/ACk8mLjZriOB/0pK9iLLvDc2XCQKDAa9tuyqDnR
         Py8qhSyef2Zqc5D9AnLnHxLi9B/Gd4Pk0G5yyZ3LSSYdhtoVgmNNTR3dmw6m0ultnFiM
         ZCOKOgSIcFwgf+C75Fq/ysvUokgg5dFvUYGpjF3LwBhNPEhqI7BDI/SFtJnAicrHQcVZ
         5ZLQp/bm6JRiFyE+oCr/KOFtsiM7qHuPP+IZjFHJM/kCqirj27BxhwP0DgvNj0M4teNH
         iy5Q==
X-Forwarded-Encrypted: i=1; AL+hErH6US6KtEMfbhTaE0IK/oA7A/qI/5ZSPfJmMWe8jZayeWTOlZEwXHusZI3E6nAVVARk2KQ69mFwpFiI@vger.kernel.org
X-Gm-Message-State: AB4q+uEygj9LC58Rl1x09SjMWx/k5EW0EsZfn2Pde6NVOBl3ujEQQKrk
	d3R4beQxXBHZRpRQoEKYv393hG20JrvdEBoWlvBM3X9liZUtwK95uE0MBrClLpWV
X-Gm-Gg: AZFdTZe9IuHNAxMCPdjuFrVoj7U6Wb7p4QSXbRSHlYsIALQTRBFD21t5EoNbt0eT6rh
	xShpP/NF+wxCzLU8iiEVgSOm0WtGZ/HenepmWwEFYNT5iy32qYT2TB3cSg1xKpvya7cMIJSfB37
	1g/CNxVNec8Z4ZNXNATJeUH70r46Hfa7hajO4iWYIn4WizQGIpJ3Lr9l9M2Zagx3TIgwos/8zad
	gsCB5X0liDemexLE3lyb/wYgFW9EnVQOWSp8YOQpRMJ0pJ00M2tEG9hauqNzVcgBqzEOmOEZrpB
	EOfiFQMrmSU5HnMhkYbShxV+pJDHblyWSJ5spOOaJsbIcbAEyEoFL/9EfnqLRTmi0GhvFbAKcMX
	q+aYQ9s69kr+6LOCwrRPwAnkHLYkgXvQXnCGsPNZvAQs/C/U7u3oGoA3QdeRf/Eabvu6cDgirT8
	/OOt3VlYd6/R7U/FUmbpvlrtGgvpmXzIAUUi2ACb+YK0ZQEmXoWS3qXyi8kySlAxYIFLuFtQFR0
	MS7QZQIHZBKCthNgvEZqf72TeL4YgSWmvR1qhIFRBw9PsjDdTrfhCxwNIuBkVFlgDwEatge8jMN
	a2WPu7xEQuTp3pQ/YdE8zxaQIVWH75nHd6F+kQCqNIzvvoAWPfrUurxVAKVW2h+Ex+D+8ycAr9S
	rkbyDnY2x4RLAfqqVgwzHUE/GROkx0I2phWFAbw==
X-Received: by 2002:a05:701a:cb89:10b0:190:da74:2c89 with SMTP id a92af1059eb24-1c9b7132fa4mr11747844c88.21.1798235796854;
        Fri, 25 Dec 2026 13:56:36 -0800 (PST)
Received: from nb-x1-03 ([181.94.226.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm59581821c88.12.2026.12.25.13.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 13:56:36 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Fri, 25 Dec 2026 18:55:35 -0300
Message-ID: <fef5fe27-c0d0-4588-afc4-fea4e30a6811@gmail.com>
In-Reply-To: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
References: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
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

Under a Write Exclusive reservation, core_scsi3_pr_seq_non_holder()
lets a non-holder through for any command it does not list whose data
direction is not DMA_TO_DEVICE (unregistered) or is DMA_FROM_DEVICE
(registered). The direction comes from the fabric. Tested on an iSCSI
fileio LUN with emulate_tpws=1: from a non-holder, WRITE SAME with
UNMAP=1 and no data-out discards the holder's blocks if the non-holder
is not registered, and WRITE SAME sent with a data-in buffer discards
(UNMAP=1) or zeroes (UNMAP=0) them whether it is registered or not.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, plus READ and the
read-only SERVICE ACTION IN(16) actions when they transfer nothing,
and keeps the explicit PR OUT conflicts. Patch 2 rejects WRITE SAME,
and UNMAP with a parameter list, without a data-out buffer. Patch 3
allows VERIFY and START STOP UNIT (START=1, POWER CONDITION 0h) for the
SBC emulation. Patch 4 validates the ISID in iSCSI TransportIDs.

Changes since v2 [1] (all from Sashiko's review of v2):
- Patch 1: iSCSI clears the R bit when the expected data transfer
  length is 0, so a zero-length READ or READ CAPACITY(16) arrives as
  DMA_NONE; v2 gave it RESERVATION CONFLICT from unregistered
  non-holders, which stock lets through. It is accepted again, from
  registered non-holders too, but only for those opcodes and only with
  no data transferred, since fileio and ramdisk execute a READ in any
  other direction as a write.
- Patch 2: the UNMAP check moves from sbc_execute_unmap() to
  sbc_parse_cdb(). In v2 it came after the data_length == 0 early
  return, so UNMAP with a non-zero PARAMETER LIST LENGTH and no data-out
  still completed with GOOD without unmapping; at parse time it also
  runs before core allocates or clears the buffer. The changelog no
  longer says that core clears only the first scatterlist entry, which
  1ecb732b4524 ("scsi: target: Clear all control read scatterlist
  entries") changed.
- Patch 4: Fixes: c66ac9db8d4a; <linux/ctype.h> is no longer needed.

Related: Sujal Tuladhar's "scsi: target: core: Reject a data buffer
with no data direction" [3] rejects, for every command, a data buffer
whose direction is neither DMA_TO_DEVICE nor DMA_FROM_DEVICE, unless
core sizes the command itself (TARGET_SCF_UNKNOWN_SIZE, as the USB
gadget does). This series covers what that leaves: no data buffer at
all (DMA_NONE with length 0, which is what iSCSI sends with no R/W
bit), and a data-in buffer on WRITE SAME and UNMAP. The two are
independent and apply in either order; a WRITE SAME with a DMA_NONE
or bidirectional buffer is rejected by both with the same sense. Neither
direction check rejects the USB gadget's DMA_NONE, unknown-size VERIFY
and SYNCHRONIZE CACHE (checked with tcm_loop changed to submit them that
way); reservation checks still apply to them as to any no-data command.

Tested on v6.12.113 with the series ported, with and without [3]:
iSCSI with two initiators and tcm_loop with two targets, the probes
above and the zero-length reads, UNMAP with a data-in buffer and with
no data-out, the no-data matrix for types 1/3/5/6/7/8, the TransportID
cases, and the PR suites from [2] unchanged. drivers/target builds with
W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, keep [2]'s
registered_nexus declaration (adding read_cdb next to other_cdb) and
its lazy lookup before the "if (reg_only || all_reg)" check.

[1] v2: https://lore.kernel.org/all/5813530f-317e-4164-b85d-9e03d36290b3@gmail.com/
    v1: https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/
[3] https://lore.kernel.org/all/20261218123026.88326-1-sujaltuladhar1231@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: core: Reject WRITE SAME and UNMAP without a data-out
    buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c |  57 ++++-------
 drivers/target/target_core_internal.h   |   2 +-
 drivers/target/target_core_pr.c         | 121 +++++++++++++-----------
 drivers/target/target_core_sbc.c        |  20 ++++
 4 files changed, 107 insertions(+), 93 deletions(-)

-- 
2.55.0

