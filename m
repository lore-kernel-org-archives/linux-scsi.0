Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647431;
	b=g3QQuD16eYpJMtyAjvYrMGVwFodgQHyzIgS5g3Ts3N2lcxOTlQ3/9H1jA5inuhupGCtV
	 tpHx3ixKNcw7HkKcRRg8xCHshBhb9BSpN990zBkLiTDMBxEIfJOjlOQYX+koxdOV81XAd
	 PaiV4jBIz1RgUQ+NOHj3iuaLQluek/e+HbNG42WjJhzbqMA+GVYBdTA8sWjVpPlbgvSrt
	 YFlYU6yYrafQvKxMDUK6JxSqE2skjMK3os35jNz6Q3dZpWxg3jKD9OnaltxRSjjgwk4GG
	 rDmZ4iOd4dZOGavu6UR32MJ7mKYEycF4KnhGGudLrsKpu8fqyYwn7DPKdgsYOYiwXOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647431;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
	b=MRysb44m9elaECGrMQgQbWvZrMHRlQ3VHzrM9WwJtKdTrTsXo6eYXUNRknO4hBe+J4SK
	 3ZtxoiRsg2xamdZCdzQEDbdHgqqbVVgdKrDUR2W3PNPaGBx9o3PEp2L69zNgX18eLudiz
	 zMXhXkOqfso8ZBwyYg1MoNQ00dNI5ZmYnv2bbE3nks/gQeHV+BsiuZuOEAntbKlyGhso9
	 rFbnq0awgCwWRkbVHfJ6vqJxjVo98gFpQPNW5MKWgGxvRLnH7y3KiEn2Q8p+5buNMof+7
	 okOwVo0Alu23WCmxoOhVzrE+2TnLeIdlzYHLMRkDw8n9+wwWjVjaS/Oj08K+Yrt1K/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D5A606A31F
	for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 16:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1D5A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Db3wqijm
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9247e3a4c23so52481696d6.0
        for <linux-scsi@vger.kernel.org>; Wed, 30 Dec 2026 08:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798647429; x=1799252229; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=Db3wqijm+RS+LPuXRdGg0fS7Jm90p/mstrSJtkQIMon/qTcIWXhJWcwsfVNnF991xf
         ZU8X4ZWqJfi1TIy4wMcZtShPeFrTMIWg/+/SzeTQsuygqfE9rnL/CEL9BUd0BcMojwLu
         CKZ29/kVH+O3gwvdBP9KgtC6zWlpIAw7wJQMZSHU+DYwPyWWW2WV8X0nTm6SJfujRrzK
         UY7iu8QEkfi88j+yV8NmXtI1Wm/3iqNrSkVSJQiBDc3Clqpiu+Bh0E5UCvVHFDkhU7RZ
         4Hu//wYlvxcNaTrWVtQQAsJFZZVzg+YZShpslrTLVWPZPJ493uN/m5b50UYovoZcGhd2
         ITwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798647429; x=1799252229;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T+OLGWUon2iooSSsfOuoxImFO2EUyelG4mwLJ3wlTFk=;
        b=mhwAz9/p++LAP5HBOnA8anijnGs/qtN0+NsUWcPfX2AyCisbmyXuMd5EQ3v2N86qJ9
         8MeHvSJadGwjiYPpv1JS7njjv+uqaIYA2qH4kBvGHs3dhDANvvgznYQ5J1sV5aWx6tHT
         s+WTLi/pPKxzIMvqVOAajVNPobL0kODVq0mq8qIhal6QB3WlYRol31ZDX1JaEvrGNXug
         U72mNheOJ8Jtv5vCgSDw4lCjHNov5xtQXH6RS8tm0XSZRPeAhhYXK7g+/B0qBwRGa1eG
         gZ5g48zZSXtMeHZFeGHFSSOgzjXdDWEs/61UfqgODU1wn1WxCjaOCj73S9rGg19TTXUx
         A42g==
X-Gm-Message-State: AB4q+uGf83fx28Mz+4LFn5NxyqnHVFcropEqWjm/NiIyLgW6ESw9DhfG
	zuv1hU7mgF4EZ9dwY0n9suCMfoaq3aHqZ1A1kNZEJZlzI1dMmxIlAX57
X-Gm-Gg: AZFdTZcsg01FFu6BvF8gb1fV4+wkrFFgWLidHPTh9a60AhgIRObS4q4527QBZ3Rpvwq
	Pkilb7OFo07HrpmDN2B8hSAhNueTxEMwtPaOSnQWlmjtCp2OZKHQf85JcQ/pzDtXWHSeWibwwl1
	JEAt1MFB7xcQfP5V4w5pjcbQB55/FgzWUSsf2g0w6n6H1Mpm4wAM8Ioz70PEiAYIZy5nEW+3OST
	/s1lXZ1eT1U1+A6b5eGgUSVxxfKZJyC4nCJZaH2qxUOiVkG/5W01kY/67rX5zmVeZIKvPpqj/og
	O3R2OgaIH+NvQibv2dWCpOqlIXfObw8e9Wre+W7mRDw6ixAGaSQ+Y88WvgP+Wg/4P300pjSBR19
	0nRKrxQX+/W1cBo/AwaISYJRbWG8wIkaegZ4tY4WurPln0uhZrh/EAE2vPp3uInOnVi+kFAnmVD
	DObWtTCX55Y1eSE5+z7I1hCqcg03oIEsX9Kl2bEazirg7KyYBIO8IctkNn2N2J0OVgA5jNngkG5
	l7Bk56JVX96J5XQWccI4Zqbj58gdWwsPAWAuoyHIzfnSzCe/TsTJ7sFvTjXtY6CmqPs9N8rcUnU
	FJn3JrHDx+Ff3HDuZbhMHMLuU1bLyo+pirvzR0tKZXK5leBRInLaueRwxviQWAmZ7R7k32jfYPl
	LUdI8CI4ygAB/2pO8vWt+4k7ndy9L1Xw2jdKKacqwfP61irmz6Q3nBb7Tp/P3AKrCB4A=
X-Received: by 2002:a05:6214:1312:b0:924:7d82:f195 with SMTP id 6a1803df08f44-9249fc86411mr499146596d6.25.1798647429461;
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
Received: from cachyos-mpg-x870e.home ([142.188.21.115])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm283408026d6.5.2026.12.30.08.17.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:17:09 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: larisa.grigore@oss.nxp.com
Cc: linux-scsi@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 12/15] ufs: pltfrm: Add a flag to manage fixed rate clocks
Date: Wed, 30 Dec 2026 11:17:07 -0500
Message-ID: <20261230161707.272735-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
References: <20261222-b4-ufs-s32n7-v14-12-3de35659645a@oss.nxp.com>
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

> Add a flag to manage fixed rate clocks

Tested with ufs-exynos passing UFSHCD_PLTFRM_FIXED_RATE_CLKS and no
freq-table-hz in the node: boot, storage and suspend/resume work.

Tested-by: Trijal Saha <trijalsaha2012@gmail.com> # Google Pixel 9 Pro XL, Tensor G4 (gs401)
