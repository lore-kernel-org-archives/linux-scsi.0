Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796699878;
	b=LrRD7TlbytoRGyN8+jwgyZ4stadsziQLDoNt+m+QvUNsSfo8j9DAlDCugQ3j9c4WBgkt
	 H7sp1SzkxTbkBe2IG5wi5oLj64n9kx5Dowib2Sl9QO13V4XPAFnHSZ13lqC+qbaP7bjcW
	 DRTcVXxbwb+zFsag0uNBYbjI0O/wBrm32eoztV8dhCZXsp65CrfosLvq0YGcgl+kHwSwD
	 UwMAaAhlglBfWnzBgZ6ZV2kt1wPL6mAi5+wTlJQvWiJTMkslfw4VrMAbAqfG5kUzMSLwJ
	 6liYMI5g46F6WpZbs5Yi4jFzTh66fm+3L+OwKGI3KUCyheUtmmuCRqawUnIM3lXorqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796699878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:In-Reply-To:References:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
	b=L2FfAiFcZbBGueugfDEoZYy1NfrSSj78brbepJzrv/dkbg3DF5sbT40Ywv4ZKFTPWg6k
	 WQxW8/1YaWy+IqoYy9qhqhfxWiAe+JpmjHrocEb4NnxwGHtyrRhjuvFxDNHiRxO0r3/ul
	 aGDlEQZlOsQ+ULZMfwXgGeozQ4PbFfzwIHGqH8Ou6ox53senaRJJ00pd1ZJHIvBBPZhaR
	 SzS+GiezZxN2UJH+rYmB9WTsqkwZa4GGc0Vx8X/bFvWaqEoc51s6052If6DKG5ObaEqCw
	 Pxyd/zAiQ5K7/YEF0JcRWjNUv7UaGFjk15DkFiutrjpJCQQSdMkmf4oBNeAZGhWuA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jbRRywwJ;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C572E606A32D
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 03:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C572E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=jbRRywwJ
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso35854105e9.3
        for <linux-scsi@vger.kernel.org>; Mon, 07 Dec 2026 19:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796699876; x=1797304676; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
        b=jbRRywwJ+w+jH4XvyfWvZ6dlfoswvxgsyqsXd23dT7exvnft4BAU9tcwOygzHpzLEs
         isumaCUBjlvFkI0Xljgp3Tib4rJa5StkPKyuO/bw1OcvhUY8VqEEcG91Brq+AySPqS1k
         6DnvH1a6UE579g9+ujZPwrigWAkrPINcbz8hQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796699876; x=1797304676;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YR8KZ1KXCxBgAsPWTcxhCrwbtYAHouXM2zPf/7v1520=;
        b=SIuiD2wId9RvFmvZr7HAcVEPXSVerZJSrKC4NIN3EqmOPrKtzPA+M32gIB2InDBGX6
         a5P9r/hJmkNdVRPJuOTuGeXyH7F4NymHrIpExDG5VI2eXgoW1VDDunQ9lK3Fs+/RJeiJ
         i9hcpFcRXxhhUWjIVFm6M8eL2J0MJDbFCNrdAUcMCpLIVbiXqDcxCGodCeAMmRi+rzHZ
         nz65Acn8e73+7KYWDYIoT0N4aylJcPOwU85yJ8PH978Z0/XbE/CGixo+VQMwUPgpQgiV
         L9Bj9omwS83ZhLcoBD6jeupNS9tInqINyUbNvC93ICZsoiacFGtNZdH3Kg89E2Lb3uM0
         AmAQ==
X-Gm-Message-State: APuU4Z9G5dt6qPfXg543HZcGOGx98yM9lRTwPiLOYZqkbvnwmDxSN6ib
	QpEmIveCFZn3dwsP4xPYMccFyKgC9i0pSvwWvo3USDFFzDQOFvy/syluRaY27BUNFTmDiBNU7sk
	yaVhy/8rwuqQJi4Y=
X-Gm-Gg: AZFdTZcKL8Crp+kfSj/d208gDgUCjpDRQBGVzCdNaUPRAw8mYCcBjzjVPGd3quGEyIX
	ExzfHPWWusjD/OvwVe5Q9TuYXKcUHU18QC4ddpHT4CH1LY71DZuaGVklzv6nPAhz8J2qLO4JTDr
	RgTT412L0A2G8u08GU8y5igbOALz3+VzNmJdrEP1U6lNYddLwoYPmi7uW4Blr2LnEBIqvYuT6x9
	pY6UIvM6jwQ0U4Bbhg5UAci6k27zIBOmA8FMg/NLAYGY09n3IpvT7pY4yPGmjf4t7Cz9oDp5RxT
	QxuVlPn3YhGTNt9OK2+muDnfusHuFrHy6u/Ocwp1/xDiL9Siz3CrX7hpDBa94u4nyAqm3hlmJ2C
	A9P4f+Fej2ExkAh+V2cdIUMJt50BRXJWI77qVg1d/jmkW+sXhugcW4QxgJ5RGF65xyHu3xAejQH
	GINXJ9pRkNOS2XvtK/i6upcwn8KY89PIIGkbqht0RAyI1wWiKnbtAFzG2k0KjgGg+CXxBZjfUar
	OqcT1QB130oB1eaPOCmjGSP6lD9MAgzIjufLXneyLxwO4lAYJ+T3mUKeABfQ3MA7Oob/652/nhm
	cR1qJsIlf7HR19d/CXedv5l/inbmQ9Exj4QSG5y8TIZVfTu+4/xWxDoGJJOdQOgqtcNYtx676Iu
	RAsvcVrl1AEisfR9xEhqGSjlQT67m+CSqW+4qFfz2POUNqiqlQTjM0OOval6XRYHnLMc2a8xI9h
	VVMAgBdXbc+2imGIe3MH3HG2VMHrVPli0vE4wat8yMrVCSKbLPuL8fE6Kg0nta
X-Received: by 2002:a05:600c:3e07:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bbeb6eedf1mr236188175e9.2.1796699876206;
        Mon, 07 Dec 2026 19:17:56 -0800 (PST)
Received: from [172.18.0.2] ([37.120.207.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07e58439sm19811725e9.3.2026.12.07.19.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:17:55 -0800 (PST)
Date: Mon, 07 Dec 2026 19:17:52 -0800
From: Chris Down <chris@chrisdown.name>
To: sashiko-reviews@lists.linux.dev
Cc: linux-scsi@vger.kernel.org
Subject: Re: [PATCH v4 1/4] scsi: sd: Fix stale max_hw_wzeroes_unmap_sectors
	after a mode change
In-Reply-To: <sashiko-outbox-253134@kernel.org>
References: <cover.1796609223.git.chris@chrisdown.name>
	<bf0b160bf12518df4fe4d4f931341155e317259f.1796609223.git.chris@chrisdown.name>
	<sashiko-outbox-253134@kernel.org>
Message-ID: <axd24Bg0ybeiimjX@chrisdown.name>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

(Now prepare for answers to the 999 Sashiko emails...)

sashiko-bot@kernel.org writes:
>Can snapshotting q->limits before freezing the queue restore stale write
>zeroes limits if an in-flight write same command fails while draining?

Yes, but that goes for every limits update, not only this store. So I am
not sure there's anything to do here, but Christoph please tell me if you
want something.

>Freezing the queue before snapshotting q->limits would avoid committing stale
>limits.

sd_revalidate_disk() sends commands with the limits lock held, so freezing
first is the lock order that c99f66e4084a ("block: fix queue freeze vs
limits lock order in sysfs store methods") got rid of. If this needs fixing
it should be in the block layer for all callers, and not really in this
patchset I don't think.

>Should sdkp->zeroing_mode be restored (or only updated on success) when
>queue_limits_commit_update_frozen() fails?

provisioning_mode_store() and sd_revalidate_disk() don't put their modes
back when the commit fails either. That came up for v2 as well and I'd
still rather not add unwinding to this series.
