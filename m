Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258981;
	b=ZnJoPrJvjzCTAYNuiqBkWCqGmF9NKQukm7bfkGtw2CRssdhBH+cHvqG+0TPBuwZSN8vb
	 yZ2tW+jfwWghJwMGLWyPsz9ktdD1Zk2Mi77sPNyXBSYm+dKSXWH6JkS8Zesg8vy3Kdpyk
	 8qibWI5yJPjOKr+sS36pg1Z0W9ayqS99vDnC5N37JCIUEXZXsQ/ccFu55AC4UH0VBPUpl
	 xv19Ebr9rdiN5CwQL6AmdV3Jwex5pssY+d5HxU0OwO8D03YqUvxStHXo2AZpGe/Th9W8B
	 J4GBquyOoZuSS36jcU5RxYZEh87f41xMTzKSxkBqRuLqtHKoIeigEfYFWS+/MAjko5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
	b=hUYSwYYS17y9Jxy2NijG/Vo6v7kU25NTVDy61UBA55lg7YHv67vR4rlSfvwqX52lCCY1
	 vJnFDFYfDOd/EfX7Y137gaK5ydXithEPW9ko6HgVPdkMUTUkzV7EqxcOhMe9sgqFcjBk1
	 2orlX18c3HBc4Mqhuc8k5uZguscXqEEkaYuMBbvZ7COGyvTASf5vAvXAiUQ+1BKd3z6BP
	 v4+gItuwlMl6DJ99QLSpVJRCdHmCLI/LUYqdUtCe0CRYjtLf+urZTV+S9zYYkFleaB+FV
	 RACmiyWDY+zPFNdwuulhB0nxumoieEfjIIJE9t+G9ll2B3x5rDKy/Yh0s0tUwj0D2PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQJu5Iow;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24028606A32D
	for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 14:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24028606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aQJu5Iow
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5e015ce05so2326178a91.0
        for <linux-scsi@vger.kernel.org>; Mon, 14 Dec 2026 06:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797258980; x=1797863780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
        b=aQJu5IowgP0JOCXxADq7man4yzjUl5STABSeRtwEWQyoJSMzv/lbheJ4JVHsbrr57K
         J6teZx3N1r8gBWz8rKZeb71G6hXytZpqfGzOZeiYBBr4KfkjAEXm1brA1+WIKcQZncYw
         GGFIP6FzQrgkF7Q8wOQ/3uQ89tvTV2/a7vEy1Dn2KTbPxr5l8jbTbPns2To3QfMiuQPL
         dBxJpC1XSBDeUa1if7uPUcWVCw+CSMOeQzeT6IQw+KEO47Y6SMQ7I7w9jnIl/yGF4gjQ
         ZZD7Vk5/K9OtZFC7GOXhnklfgwBXp5n4BFiariRM8l68lUvpnrj6oELZMDCFDbqcCK8K
         eRKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797258980; x=1797863780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f9VnXgsHwKCWhV2l8S2bNgq/4HJ6qmXYJrh6XUqi0No=;
        b=p2RXzhYgoheM3fJgucX3PZhwoI4HOOh6MK7p2GXkktuMvYfkXis661k2/sgn31CCbu
         lYYE5366fgecM+tLyZY6ydjboGBhd1eYABQgIHdrJDCmTc8RsfJgOUNsdF/3EJkK2Djo
         HGz8GS2UFltBcoZytpVIjO2TxyR5x7PjEoin1+pep5Dw1H2JmZ6hnbQdzGeuOhF+f24i
         H0CRVJkAZrMgK8yYIFeMOG4LzHnIuHNLcNbMUb1sMQipA9ZrixCXZIaEJnndXGcYLRff
         F7G9Nm/hXknDL72jGb9CZTUdFYwZ0BS3OkWK5xoULFJyt09Uv5v8jHayFsn/YdBxZ57u
         BiVg==
X-Gm-Message-State: AB4q+uFUD3JTG0SpYJ7K2/4aZDfn8MWoyBhZ6eFG1SGjkKaAPoMMdF9p
	BOU5RK5kmMiqt9bzW3rfMICrAJs1HClVmzwT6lcASfh2mgowzESXQ/LE
X-Gm-Gg: AZFdTZcOsCM7P60C5QQlY+NAH8Xw0jGltJ3/GbVzl3Nu8L1dpQiFktOBtSi3UIQtI2z
	cPW2bZ6lxv+LVSVliRWctonQUfaS+mp2Y3sw3VmFga07buqMkwPobdPWpUuTde82FXR1qN1GZ5a
	JJ1yn8G3Vp7cenwCmbDIuts7LRgtUfagGF96xggIkX5RDwMzoNisDx7hXqCPV8EPpCNrLG8GIUw
	XIDGQGrKEcnqZtZAjNks+yeN8HvXVM30XpsdjlMdprVJJCPD/AcvD6Lt05ubncHPCtQD9K8p+4d
	cFquW3RGUHwJQriEocelawQKkmqQLZZrIs7Yg+eie5SK3c0f7bvDGxY8LQ3PRQ8ktHzOoi2NQkl
	ISvn5MGK/WftxWec1hPBS7ZaCcw/LZpDdefat3p7dSPCMHEo1tbHO5Fm/fxigGuKRCd/cEygJwF
	lj8/UJb6Iu1fTPCPwXrOls9UB8PTpXwnCbmW90sjSXbOeN6o9pZ3U1XXjRpgfX5JCtfwJdqVbTh
	6NXAP2jS7KbZmePDiv3UxG9HnzXrUfg1IHYSp90opUpUa3RZAEHOFM75s06qV86xElM05jeV0Dj
	dH3kpYMireab6WhgoWx34hmhDRR0tObZz8rCRubPREe6EdGIfatyiacyzwLJjdU=
X-Received: by 2002:a17:90b:390e:b0:3b4:889:883a with SMTP id 98e67ed59e1d1-3b8ea030b48mr5018368a91.66.1797258980325;
        Mon, 14 Dec 2026 06:36:20 -0800 (PST)
Received: from localhost.localdomain ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90b9cb2sm10750821a91.0.2026.12.14.06.36.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:36:19 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH 4/6] scsi: ufs: exynos: Gate Auto v9 HCI clocks while the core clock runs
Date: Mon, 14 Dec 2026 23:36:17 +0900
Message-ID: <20261214143617.637310-1-parkch98@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-268568@kernel.org>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com> <20261214-exynosautov9-ufs-host-v1-4-e191348a384b@gmail.com> <sashiko-outbox-268568@kernel.org>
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

On Mon, Dec 14, 2026 at 01:15:59PM +0000, sashiko-bot@kernel.org wrote:
> Should the POST_CHANGE / PRE_CHANGE ordering apply to all Exynos variants
> rather than being gated on EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK?

Exynos7 and FSD also have gateable core clocks. However, the clock
definitions alone don't tell us whether the vendor HCI registers
remain accessible with core_clk off.

I've only reproduced the shutdown hang on ExynosAutoV9, where reading
HCI_CLKSTOP_CTRL after disabling core_clk stalls the system. I'd like
to keep the ordering change local to ExynosAutoV9 for now so we
preserve the existing sequence on the other platforms.

If testing confirms the same constraint on other SoCs, we can revisit
the common ordering in a follow-up patch.

Thanks,
Chanho
