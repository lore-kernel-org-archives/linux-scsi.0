Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729140;
	b=g7b505YjTn1znPxY4EuqChbqUVIOo/GZUFJEAnhLx3pnYTMNTSsFExoUff0KKJcI0tI0
	 9e76zbfIpiGqOJH0U25rut634OuowmpbtKM+Ajo4IxIXYMr7IqRtIY3UcQhhqiQ/sOhJd
	 5I/TkVeK+8AB/43KrhcJUN2eBEHakRLXsK5Fw+ywKvhD0YjCvUTO425PSxrO9p9VKiDAW
	 6em6TukEUWWQatoUOX6JOATM53yKrig7+OPifInjcBK9sZuwC7dj2/1e3bT9AFroap+5F
	 c1j0HuH2H3mJAYYCE88KxF1qNVPrWZ5vNdrAj7sDDxWLzVK6jiva5KM/ocfTTuwxiig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
	b=NfzPmOUsdZyd1eSOft9Xc7qhjiHCnUoYQh2QiOBTL6mVfLGl5d/9f514KdFEOjiD9vk+
	 gCwp3Tz0HPm8NTPiran5BKDO5tybOcCPMPP2BbkYnY63RzIfSW98aRTy5g2o6TJQ5tnpj
	 YQgR5DKMH5obt48cSMlLclQbUp2gq1mAvixhsjqbPsKoSixWha4fNUbnIJ7fUaqlkByn2
	 AEMA17gau7fnJcxq+J/nwIoI+z46ONkbJVpqWYpulAGgOQardEr9s9V8izYU6oAiHlCt9
	 xU5Q64JxC8/FVtFpXENiek+7C6pqOPI+XrU4zT7XP0dG/mPi6fm/WfITAx6XdZPbxVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy1Oe3w;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAA30606A32D
	for <linux-scsi@vger.kernel.org>; Tue,  8 Dec 2026 11:25:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAA30606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yvy1Oe3w
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so30380885e9.2
        for <linux-scsi@vger.kernel.org>; Tue, 08 Dec 2026 03:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729138; x=1797333938; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
        b=yvy1Oe3wvXqgQpemhsF4joNKyg91YvYV/P/ni3eAaWiBadaYdtF6nHolAZ7ArbjHCi
         PyI/14FFGirXbObpajuP/sI6wL24DLjYIV/+oc3DQoZKpTZQET/6C5XwA+tPROSablz5
         c/I8ElGIcmmNL/f1zPj0lQLBJhF7CExPkQjswLesKSVnUyZSX0Ss4wBCo7H/V5+tKEke
         X+FI8Mc/uT7qlPyhJRpy2AIqUGqnA6TJZSsluhR66OSxa6vKZYRREy6vqFKBXduSUq2m
         joOgASt03AX9iaooO25AeaziWWCE8R9oPCLP9Qjo/qgFOCVkIk6SdT9uQjVv2Wfoxe6o
         WCyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729138; x=1797333938;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6BPZ+IYwBXM4WPRH07YHxraD/H3l6LdnkHiKYUgVdk=;
        b=Z3YqoT1zQEB/vCDpnBoLtKKEvOVXsyviQbNTFvcsJbEYDymh4NpmEa9rrl+61ge9ul
         R+dX/9dd3stFqxZJiGk5dYQWEkqUL8Q/z0nMgHtbaQQ0j6zsVDq6Vn/Qg5O8BWasrLij
         g7YdiM5WRJ7OtpEJQ29VxjZgeI2JJN1UzUKQ9dLaW09jxmHzvynlNrn5QIC3dG2Es5IT
         4EK0I2BMZ24Jr7lwzI4x6MNgpwqvSgmxGjTe9h8FeE6CXHU9nuKiU+QGSHP0LoCDDhtj
         izDjtm+LkV9vGcXf/y/uzbR04WP9a/C6nO65ZrtSejnRSoWzmwqc2gjOj0wmcUwHxbaK
         fhaQ==
X-Forwarded-Encrypted: i=1; AL+hErGZA7Hkzvo8FHi8ByoybK/KzzPRcVgfHJkGpq+suLODV+bvYd9CkpfFKFBPeb9xYGCNtJqcXYAzustH@vger.kernel.org
X-Gm-Message-State: APuU4Z8XrSG5kYKM5aQ4l/BKKRq8UNgf25khbfb7fvO2QcUvOxtRX3yW
	W41ObjOiseiZUdY6AHe/aXkFHdu8z3ef6KGRPnuzzU0JTJ1XMr5kBtr7
X-Gm-Gg: AZFdTZd8wHN4miHdM71uQlPEsApBFh0tu+SOVwazd58OmSGy225kFn4RzIL5ELJjvi/
	nlVB+xP8Uuta1TVTEmTofZJiV6oVxZUmXpwImqJk3zUm1VIksV855Th2+O3jmFR+KWvbPgDG5W+
	aog6F9DGuRl2XJfy8iqMglDTSs8ltdl8c4KF45jPM8+J3DKDh48iJ11MLsGi6RtxpnxF5K42LkT
	2ebaN6jdpy7aXLLMrWKzG5j3yziYEOwAwzYcuBY17zZ7tmMwmkarJkJD6F0nW2btREDvsA6ljHx
	NaLp66hn4l5TYAvc8S9n3XZ7b4AQM7TRF6SOeHkW9/EAmYapZmc29lXZpLRI6jcBhfH0fknG+14
	bKVGJHD6LsI234fhyFz/K8+BfDEtK0mwNvSMi4OR813iqK+ZCnlEdrzivYKTRs7UpJ6GUtDPLyK
	DCV/kURUz1xN0a7xj8J3/tuIqxZp8XwSk6rQcl7tAFQRb+pBECxmidEtOdNhjOa2AtdwN7DFEXj
	74T8Np5+Hkn6x+lIQ/rKK7YbnO/wH086fl/RGj89M54a3a8MeYD/KN8tQ0RBXG4K5ttCbZ68pls
	BV2mPVIHFw3C6gQytW/azFkZpKQv6B/+cUYmwSigpoh1j4kekXs=
X-Received: by 2002:a05:600c:19ca:b0:4bc:4a5:e2de with SMTP id 5b1f17b1804b1-4bc04a5e404mr74978155e9.1.1796729137706;
        Tue, 08 Dec 2026 03:25:37 -0800 (PST)
Received: from [10.176.237.11] ([137.201.254.45])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302b0c9sm29258209f8f.28.2026.12.08.03.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:25:37 -0800 (PST)
Message-ID: <26c32e9601cfd72f9fc8ded97961d1fe99fdd41f.camel@gmail.com>
Subject: Re: [PATCH v4 2/2] dt-bindings: ufs: amd,versal2-ufs: Add reference
 clock
From: Bean Huo <huobean@gmail.com>
To: Ajay Neeli <ajay.neeli@amd.com>, mkp@kernel.org, 
 James.Bottomley@HansenPartnership.com, robh@kernel.org, krzk+dt@kernel.org,
  conor+dt@kernel.org
Cc: alim.akhtar@samsung.com, bvanassche@acm.org, beanhuo@micron.com, 
	stanleyjhu@google.com, peter.wang@mediatek.com, can.guo@oss.qualcomm.com, 
	sai.krishna.potthuri@amd.com, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org, git@amd.com, michal.simek@amd.com, 
	srinivas.goud@amd.com, radhey.shyam.pandey@amd.com
Date: Tue, 08 Dec 2026 12:25:34 +0100
In-Reply-To: <20261208092123.740245-3-ajay.neeli@amd.com>
References: <20261208092123.740245-1-ajay.neeli@amd.com>
	 <20261208092123.740245-3-ajay.neeli@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 14:51 +0530, Ajay Neeli wrote:
> Add the reference clock supplied to the UFS device.
>=20
> The AMD Versal2 UFS controller supplies a 26 MHz reference clock to the
> UFS device. The device bRefClkFreq attribute must match this frequency.
> UFS 3.x devices default to 26 MHz, but UFS 4.0 and later devices default
> to 52 MHz. A mismatch causes timing violations and link instability.
>=20
> Describe the reference clock in devicetree so that the UFS driver can
> obtain its frequency and program the device bRefClkFreq attribute
> accordingly during initialization.
>=20
> The reference clock is optional, as the binding previously described
> only the core clock.
>=20
> Signed-off-by: Ajay Neeli <ajay.neeli@amd.com>
> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>


Reviewed-by: Bean Huo <beanhuo@micron.com>
