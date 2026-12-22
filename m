Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983179;
	b=UVNphRQ5nQ0hEOn5i14tGIBrrWwAcFZLH2jUpE6XLOacWjl9Fch6VOdM56ZoeB9I4BN0
	 FGn2WBrFZ/f2O/jz3i80l9RqPjp83P9e6MWxr6gLtMihuaD2qtakwhqYwvbU9nBUDBGUh
	 1LQaV99lUnbpt0nMOhExjGBV62T8p9HyFyY0fZKSMioM5u0n+G5dcl9VhKm5OKT80QScX
	 YlRoYOwuxail41dVlqOYNLvrCdoqkZ9RdJzP6xx6iclIJe6MLb0ak7U+aBcBO1kmI6NOC
	 QA15lJ4ToNHNHwOOU/yArNXZMgFlQUxR2cGc0eijw/zdfW7gLtdtAyj38fPcQNeRNJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
	b=MAM06t8b2tnAEbk8jocVOHfEc9f+6zpijU0ef6aKWme5W7MvgPu4xY2WMYj3iJ2oP0cD
	 7KpCvkoWIXQ4m/qM19s4ReE/o3H4lNIi9KhjRHqrjlR5/8TqN+oU5MizI9DS8a69Wadma
	 TIZkKArY9TNJVmWNpQqnlYkyAkk3coo/QeoXBtKJ5huBRA4JFw5eoOEq/KQPK5HniJwlk
	 GcRWC+dhRooehZ2NqdKThDlQdr+u/tLJ7NENAdI83XfZ+Mb/4QtTDmGV31h8hmvfH6n4w
	 E3UOrAjssuvgu6e6AzN5tHbSA26vF4dnvl6OnK5G+h3/U7IjcsBgmdkHUuRpLZNlX1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8B1606A333
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 23:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8B1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F92Cy5LD
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so2080437eec.0
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 15:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797983178; x=1798587978; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=F92Cy5LD8sEz39JRvL05ecXcCWJNDGsKgaMhkkp4WwytxJf5/PbsSw12Mwu1oJgcPE
         qOtKxb7+uuY2Fd4WRoHRqIX2utu9YXz4iGbBcLOldfK8xooPFkMrSNVebLoZvzZ9Ds9i
         5Wqjm+vLfUnvU7eEHItO8iDjbYu2PK5sGUAj3SbSsaSs2fdfRWofAn6tafw8VfQd0lfD
         8LUPHfjD2oUoUxuGuhZhVfjEdoENcz0rS6FkVY8zm19n8Nux5mYlQJ0x3cM6vzEvmDRI
         DVsPVpVDFUOipBAHzvoz4wdTnyTldYWMz7I/jFtbN1dRHzc1GSApERSyFcjyJ58SIhMp
         sOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797983178; x=1798587978;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2Lrt6JpjWwaRGSmyyS8LhD7hbySWOcEwgxWE4AWV3hU=;
        b=GeEb+gxW1bNxBwUkf2OmGWVDDdNWtq9mJ+CCZu9urdCxRoTDYU+UESsQ5kg0rrf8FQ
         WmE6X4aJWKHu+m5ACXCPaGo+hKBFNa4hbR7fwlPzlLXTzyQWaipSKsaC6YYFalMN4w+8
         PkXQ/CTnV8wOm7KCKsSEaVONq98imFFzck1vgZsA2HtOrmtDnwmnCN3PO4sRRGFmfldC
         4+l4MxZBDDBdl37l2XMYVDFZSmIDOh4ag0glQmxWso2ZlOrqFvDnz1kteSVpJBeOp4O9
         kl73BdgSJvrHLxMY8psWMYOxJxrhcP8KTDYOLauNYE9YfRM8wOrwrejoG7m7oHCY+ub7
         UCeQ==
X-Forwarded-Encrypted: i=1; AL+hErH37ZIyz246fOPkiCYl0xfFFq+FGz67y4E8B6zejSKGphFSg3GrBVaUGyNqWburGGAkfJXw+DXaMMr3@vger.kernel.org
X-Gm-Message-State: AB4q+uGKKFGNPb9KW7u/ulOmRBsqipNI1hRlYu6mbzMIDR6yyYu9WcVb
	DaF4xhH2gT0hPNCtvk4rBOPnMVgqybTFfkcAoHsNz0qj/wpGP4FwRqTn
X-Gm-Gg: AZFdTZcRc5z/1PgUhfYqv9wg+2hFClVG/en3nwyDQHKO5IjJ6suJPQX1XtuuiQAYCwt
	F2dE4q2msUp3yssRUZaYS0AQbJbczDP3fsdUmhns/uIl07ntjP3kR6wTaxIs16liAderh6NMwBr
	GI2DfFdFeLWJex2lpVKjyUCRROBw3KFt/1liTrWVEhSLx7t5rrzYe/+YhnVFZZV7Ow32OXp3Y7c
	NwHbOjkECsLbIMIg3Fzgu/EaQyw7HPeCX5Q2lk/EJ1yHpaZSCJEPapNwjJL1tGaoz5A24XqxXsP
	FU/E2MvAdnR01bgtz2lLX6E9VscR5i9vA9ivtW2C8/spg0GnKOLlDcgRGgQAqMZHzGLlrIlY6G7
	kcod3tLH23eFotIicmAnEpmBv3skueoCJ63/Sq71QYp9mks0fPcYNF6/g5ap3JZjanK5IHaYhXt
	vcKEAHckDNUD0EZIQYhcIWF/tilfAHcC9dWzER+ysojnmdiTA5aUjfkrZJo0xahE2qWKKmTgzmc
	G3rfng9cZyVz7L28tnn40028CsM79f0KTHowQy3xEzVhXfDK75IUMIlmCrh5Z8P2NSV77fC552F
	zjENxpWovHYW7/xkE5rq6mEqDLMvAiF+v7CkA/4Afrqo5oQYTxhruwOBTfxi43TBH4P+4KSIcnS
	6nGBA/o0XlSDFj2Mb1Q==
X-Received: by 2002:a05:7300:8c2c:b0:383:f646:9feb with SMTP id 5a478bee46e88-38b181e6c60mr4644783eec.2.1797983177848;
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm39632249eec.12.2026.12.22.15.46.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:46:17 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/4] scsi: target: core: Write Exclusive and TransportID fixes
Date: Tue, 22 Dec 2026 20:44:20 -0300
Message-ID: <5813530f-317e-4164-b85d-9e03d36290b3@gmail.com>
In-Reply-To: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
References: <3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com>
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
(registered). Review of v1 [1] pointed out that the direction comes from
the fabric. Tested on an iSCSI fileio LUN with emulate_tpws=1: from a
non-holder, WRITE SAME with UNMAP=1 and no data-out discards the holder's
blocks if the non-holder is not registered, and WRITE SAME sent with a
data-in buffer discards (UNMAP=1) or zeroes (UNMAP=0) them whether it is
registered or not. v1 patch 1 extended the first case to registrants.

Patch 1 lets only DMA_FROM_DEVICE commands that the switch leaves
undecided through, for both kinds of non-holder, and keeps the explicit
PR OUT conflicts. Patch 2 rejects WRITE SAME, and UNMAP with a
parameter list, without a data-out buffer. Patch 3 is the v1
compatibility fix, now an explicit list: VERIFY and START STOP UNIT
(START=1, POWER CONDITION 0h) for the SBC emulation. Patch 4 is v1
patch 2.

Changes since v1 [1]:
- New patches 1 and 2 (bypass reported by Sashiko on v1 1/2); patch 2
  also covers UNMAP, whose parameter list a data-in buffer could supply
  on fabrics that pass their own pages.
- Patch 3 replaces v1 1/2: no direction fallback for registrants, only
  VERIFY and START STOP UNIT, not for passthrough backends.
- Patch 4: ISID length from memchr(), no strlen(); the ISID is decoded
  once and returned as text in a buffer the caller provides, not as a
  pointer into the parameter list (Sashiko).

Tested on v6.12.113 with the series ported, iSCSI with two initiators
and tcm_loop with two targets: probes above, UNMAP with a data-in
buffer, the no-data matrix for types 1/3/5/6/7/8, the TransportID
cases from v1, and the PR suites from [2] unchanged. drivers/target
builds with W=1 and no new warnings after each patch.

Patch 1 conflicts with the nexus registration series [2] in
core_scsi3_pr_seq_non_holder(): with both applied, the lazy lookup of
registered_nexus stays before the "if (reg_only || all_reg)" check.

[1] https://lore.kernel.org/all/3b6ef252-c1c7-4f71-8c40-0acdf84a8c7b@gmail.com/
[2] https://lore.kernel.org/all/362d9b46-7a57-41e6-baf8-d281479beced@gmail.com/

Ciro Iriarte (4):
  scsi: target: core: Only let reads pass a Write Exclusive reservation
  scsi: target: core: Reject WRITE SAME and UNMAP without a data-out
    buffer
  scsi: target: core: Allow VERIFY and START STOP UNIT from non-holders
  scsi: target: core: Reject malformed ISIDs in iSCSI TransportIDs

 drivers/target/target_core_fabric_lib.c | 56 ++++++---------
 drivers/target/target_core_internal.h   |  2 +-
 drivers/target/target_core_pr.c         | 93 +++++++++++--------------
 drivers/target/target_core_sbc.c        | 16 +++++
 4 files changed, 76 insertions(+), 91 deletions(-)

-- 
2.55.0

