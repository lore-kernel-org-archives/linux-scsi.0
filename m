Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969604;
	b=SlE4uJuI6Ff/Cso9SxGILrG3WA7FZKYPQxumg9eQP0BqwNh/lyxBpz1h9+upi6fqVlak
	 suWKiUggyBlxbV1N0WBUuYQS8e0m060acaXE4KfjwSbHgts5z9sAuWkoMVNxpodRVZYcf
	 ASlyi9FdXwL6GGuuKFOqQ3onq7YAvoO1/GstbNV7dCFGYYUzZYIb5gwxgR4g9tD9puI3L
	 EZ+TS51LseC6QvtPT2ZRJmh3FWAggGH4RSgaGVGzg+MfFWtu1BQj/kbY0HBPfT1E2/kcL
	 vA9UvlY0OWeIH9OYJqZRPzJFgrOULGAJgZowBYV7cGilj4Svd7sp4KMtsLBWYPYVDsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
	b=Zx+XlwY9vAppQkTdgJb/omkNqMMtZhXbwC8H2y3R3esUMDjGsGLRn74ZMYMm0i4HpPic
	 AJjvk+3ZDO2mbXgT5NxEfwzn2VUUdttScrDjRpezqWMoPEIjBCmPUTbUZcdKcSgJ+MLbe
	 B3RthCQGLP+8LCYJOAwroJZ5ffWILyphM+vn2ctFqANeYjvTKbjZ6yVGIXszPQRnomhe1
	 sVX+61N+HNvwwxbh7EfsvIggeD03sfgZ3a/9o+3UZc77r/bgk2VHxfcDc5QieVdlP41yI
	 elWR0yrSHBZXEAXgi43bGJmHD8LXZMboOCbVY0yT/AlVuU6IsdDVt1QjMOJZ5UgNB4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211B1606A337
	for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 20:00:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 211B1606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aIHPy6+3
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce3f051738eso732434a12.2
        for <linux-scsi@vger.kernel.org>; Tue, 22 Dec 2026 12:00:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797969603; x=1798574403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=aIHPy6+3msoOcHNfv3zaE7wDLsDjAwVN1Lrzy5o9UEoRyWb3Ptx7VF9vlUBuh53lyP
         doA4oe7g7G9JPtKzuCOupsTnMbZy+pgwO3tLaeFa1fE9iZMT0LVAQNS0KM1/+qi77j7y
         v67eiy07V0HfpMxk5+q9OM/T9HAEdtJ6lN475mlaGhyW17inhXUfiWjgSSwWen20IlnU
         ULucINWQaotozXlGUP2ucZf0wUYV5ABrSH+I1vq5t23M6iB/eyTOxmDXNWa3RljsR02i
         9Uh/wEPWbOK2DTd3rbuy2/wGSJoWnOWehnq0YuMOTTsGQhulaFbVP3PGQnWOrevTTPxn
         EXEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797969603; x=1798574403;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8N8bGfKDQYHz1RGYnRitS5dFZDKuPk3dPVw+cADkWfA=;
        b=hQUhp03C1z3ET0qLDMxUPYmcxNG1z3NNPJNN7zHHoWk9zU7pxbrxVZxvR28rpD6bot
         J5ALMFk2v3GIpArMtfy6QURHl3Qv1SYtJR8dSK3v+VrVpUx+BcEI61mIrUVp5ui3/O83
         cogJdId+4cFCgvNx9FAa5AaTVYFj3e2VkUa2Lm7tBQX3Jf0/LO37R+KTpLiTwtSLIMLi
         UD5zqn9yGHzGVQYhtNqdBOxzxYDOEMsfpl3izOBtkoVaEm9IZo86y6/SJlRi4OD9TEj1
         BS/bV+XKvFMbUdIIqlRycsc4UUfsQn5qF31OOGKRV8CtTBsP3jikLOeZpqAPSuJMnjZF
         tLhg==
X-Forwarded-Encrypted: i=1; AL+hErEn2F3xmskEBqkUvTr+JzNp++TrwaQ0FdhSm6snuiyKqLEDdK2BuSAmpcv5TBYJuEsq1slGpEqcUWof@vger.kernel.org
X-Gm-Message-State: AB4q+uHCQ77PYlAD1pZERJvWoKRLxziZYyKJIokqmJ1/SW6m/8mKHNAV
	citjT1DIckSdphU/W/CAtIeNfrXiieBAtxVcROWSpcoQ8qAvhTnbTYlQ
X-Gm-Gg: AZFdTZd4nOwkOeRXpbhtuCZDCtECZ1e0/OdU93B3x25d1r4L9ndMdTmB9tCBUMsaC0c
	XDnSOeYZwVYm6Z/EfCh1ll3XBOPyk/RQeAwXtnAwGCKV8wemRH2kvzm8lb9TPIr+62Kp0XpPEs6
	C3HIMXLKtdye+IeDUJFQELQ9Y0nJkJPD/mgV7M2BcuzrS/T/IcXggarIZmDZrI3+akHEYOwCOxr
	Hcy2Sr7V+DdPLzgz75VUuc1w552WGaVgzgNLOG3enzGvy9Nau3e/2DDP1yNcehPkptIqZCp+DVb
	pMevpLc1JousvS2ayBgv9S84YAojSjY5p9R0c0DCTX5BtM3cG49apG8iqH1ARBnAgolRT0d5u2J
	9Cy4e6DEScQgpQP6mLXP22eVlziAvUILTPXheUEZqCNxUTV/y9s195qAmbDMNjcwjww7Au1V4T9
	hASZ1bi5slpaBUgiEGJYMacYG1oXwTmi+Q5VnzxnvgvhX2EnLiKMyFBnuNd/pxWAkwjNEWBWtgA
	8MmfWu3G1WSSbpbGMbDz6ctDKYjdQvHkSufH/wMyJTlbMM6xWZZpyrgpFzNWXBw4W8Ul1QNxpRI
	shD/OzLYFfLwJiIAOljprZzFGS31J5rVo4HxBLp7IaZFwdyo58slhCn8IQQ06hayN962wJEMqIi
	eyzLhW2cy0L94VmiJjA==
X-Received: by 2002:a05:6a21:8a81:b0:42f:772d:ebc2 with SMTP id adf61e73a8af0-430dca379a8mr3189371637.16.1797969603284;
        Tue, 22 Dec 2026 12:00:03 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm9714242a12.21.2026.12.22.12.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:00:02 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Martin K. Petersen <mkp@kernel.org>
Cc: target-devel@vger.kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] scsi: target: core: Two persistent reservation fixes
Date: Tue, 22 Dec 2026 16:59:46 -0300
Message-ID: <af8cefad-1b30-45b9-b713-d064cd7ae604@gmail.com>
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

Martin, please drop 1/2. 2/2 needs a v2 as well.

1/2: the sashiko review identified a problem with the direction-based
fallback in core_scsi3_pr_seq_non_holder(). My reading of the code is
that, under Write Exclusive, it already allows an unregistered
non-holder to issue some commands that can change the medium.

For example, a WRITE SAME with UNMAP, a nonzero CDB block count and an
iSCSI expected data transfer length of zero appears able to reach the
discard path when emulate_tpws is enabled. I have not reproduced this
on a target yet; I am doing that now.

1/2 extends the fallback to registered non-holders. It also allows
DMA_BIDIRECTIONAL commands and can override explicit conflicts for
zero-length PR OUT RESERVE and REGISTER AND MOVE requests.

For v2, I will revisit the reservation checks for both registered and
unregistered non-holders, including the explicit PR OUT conflicts,
rather than rely on data direction alone.

2/2: the new strlen() rescans the parameter data after the bounded
memchr(). With vhost-scsi, that data can be guest-writable and change
between the two calls. For v2, I will derive the length from memchr()
and ensure that validation and subsequent use operate on stable ISID
data.
