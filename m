Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944060;
	b=MgSmme+Zr+ZuCzXJ7N2zpFKR/njKwhKYZ4/MisFIJ7NGEj1qshUKph40J5dsrL4NRo5p
	 EvUHvM+iA4mJbkz080skdgBwAqoExMeAcdO0D7uXBeW1xl/K2XB0cw0myPg3D6mmF8N8j
	 dbaqJib2gRpuVlMapxUD4RGAmbMdMeDEHwHbsCBPvG+EsdFJj/LYT76QKpVQxWICr6oAQ
	 fW+WCdJFADE07Y540o+1o92oA1bjdG98j7BT4jyfmepXXe7K/ygh9bMHIEF8RP3sKgPqV
	 pjLdtjK1/WAdZrZyRSxp6BU+9waUei7m8ChA6RCLPZzSRy1MsGVKCboLm3b+pf135ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
	b=0ngl33BUikVBA+Wj4MjUH1mFkT/v0v7FY20GqqouHf8rqIoAvK0gTOFRuPKxniUQ0CWl
	 mHG5Lg1mA3uPtMiHxqapPlaYRv8gSEm46MR3Q0riNWvnNHfVGUoQf8Tvc1HwyvVFuEltv
	 1VSoqwfBMDVl3xK1pWg3Rk+wJ5euwjYBPTIifuLefXs72u3aC/b/DcpgOhEFJpLH2gia7
	 QduB/n3XXw24GP6deuBc9zAxnSFMElhBQEfoK/Q0ngUqq3ZBPJuBudYEW/AM33qwSzJvN
	 x+F1aA4zgfpk7aB5EFPsmaIylRuLuHA8XcJ9YeB8yO4VtKusnRXDsrc2INgxG/Zm1mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PLayS82J;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4908D606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 23:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4908D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PLayS82J
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c553eed3da8so50702066b.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796944057; x=1797548857; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
        b=PLayS82JB1dICUzGbxq/Zyl8Sq9+NVUDTGGWv52xz8u00ukyjo1UGTwUEj8yrdbThU
         vgGDtHxW/hmSiJGZHQ+ekdYBD6j8rxHICH0EZ2McfghpZskFIEJuuvRDDE7Ruu4Dgaym
         ptB5IIuyqJaPv9qrLN1J+siFe6h9HuLAIMK2w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944057; x=1797548857;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kzib8pTFhPQ2rf67B/obLA5eavaPAAp2G6WMbr/y7AY=;
        b=v1xixwnsILAIzYUXNJQdJN0yH4uz3i9CFq5JTFOHE443Ehw72rMbt5Po9+5d/+KOIv
         2JyA4kFLZniplZnKvOXCJ2ut6hs+sLISEqF71fYcE2iahvc+lGNKRRuwuiGWuFKtFQI2
         0LVRsdd4yb1kSvV+bh+J4a+YMDhVdk7bSrKSJLjpdvY0zEd8uIv67PmHaAz90Tq42tVv
         ZNGwxEYw5gaSMYXYKwdjkHnFm6TLvdJyAYnHqTna+uy94MRfSauxzdsZoEL3CMeWcb0g
         iNH6eGGRFDYRozvalp279/5Rf52wLV3FOo1jjoDbHKgr2AJ4RhcWRW6NTTUQJ8X+7dJz
         JSLg==
X-Forwarded-Encrypted: i=1; AL+hErEGTzQ5nVum3B4g4fXdiXGt59v4pmgYkIKwxGocTxJwUuPKg5OLJFWQZ6INmQFza33VFuZGUTuFyqKR@vger.kernel.org
X-Gm-Message-State: AB4q+uHTyVwQ98QOS08eafTHYf6E6gXWFJ7RUuWCnQtczUDt9PuUeEzW
	uYriA2n/gUQnAmqtoAP2NvDl9Ya0bul7Ylvy6/1853Vem2dxWM3eNKyl552CvGs7Mx/6SPy7UhV
	xXHGHK6Y=
X-Gm-Gg: AZFdTZftbh6qidN7qotKzx3zxlRSOnC9A/LOxToXXI81IZ7jqpma13OGA/agwlbvFVy
	wL//dEKnYIKx5SWO1C1qdBrhS7u0FX4swpyBN7QBqmFwWyChTJmIncNKDEIkXjhUTNWNK5SZYpx
	afqWg5UTgTaHqGzX1du3LsNaSvEPazFWsqgegdvWL1sDSKgyOZ4Ys0hAIPAWQc+I3zKb2Znd5fh
	QnJbIMTYRlCodebEYYZqNFLMhYD6R8vJPKX+trhoCLXRlJaj614WL73ioH+6Fh7O5LcOdyhmqyx
	evrGadP8Hb8t6iXanVQJPFAYM90D+jw+zdhA9LQb4MkUOtZGqrp8aFAtwNIu3tosZ4y+oiojDWI
	V8sQ4wDUB8GOrdIu8Zc01lhISvnJHkbVEiINrsm2UGuT6a/Fq+DoaSLnipQGprl21ikTuZ5dEtE
	b3wDsvEANjtlhmv7fvP2PiJCOjmWLON0RicnFGEzuw+rlKxtX1eAjYQtUbXHADTYLYTGtipnTD/
	bGZ3GWwrzPFmMXhOsCjHxwZIUAjgADeqimoG9lTCqM1ysC3QYNd0AS9EDJgkXkmZ6tnwNSqejXx
	9DGygFn8GdcxkZg51sF7TXGm6F7eD8lYtUFiFLXReLh4eUdUxxeC3Cx+dnWtki6ryBRhOVauOsu
	lX2o=
X-Received: by 2002:a17:907:96ab:b0:c52:5afc:7baf with SMTP id a640c23a62f3a-c55d0cc29c4mr44753066b.7.1796944057532;
        Thu, 10 Dec 2026 15:07:37 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950148sm21926866b.29.2026.12.10.15.07.37
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 15:07:37 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so338058a12.0
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 15:07:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHel3Rb3cwgHPI2H5+ZoN1WieFCrlDSlWXRi7xAdS/3/7CkliL5MsHRef9D7zDATqbo2V9Hsp/a4zEn@vger.kernel.org
X-Received: by 2002:aa7:c508:0:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6c16be0a880mr363893a12.27.1796944056723; Thu, 10 Dec 2026
 15:07:36 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
In-Reply-To: <5d17a6d2d54434e8de52150e35a5eaa948756bc0.camel@HansenPartnership.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Thu, 10 Dec 2026 15:07:20 -0800
X-Gmail-Original-Message-ID: <CAHk-=wj3knYw9QrA_pD2uGJ3GiiwrzzU9tVJ_Sh+q4ZOAfA9kg@mail.gmail.com>
X-Gm-Features: Aa3M54oM5vTI7HJyDlbpnpxoRESz-G-3II43pTcLuqxpnsjDdttExx9ONWfm8HI
Message-ID: <CAHk-=wj3knYw9QrA_pD2uGJ3GiiwrzzU9tVJ_Sh+q4ZOAfA9kg@mail.gmail.com>
Subject: Re: [GIT PULL] SCSI fixes for 7.4-rc6+
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-scsi <linux-scsi@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Thu, 10 Dec 2026 at 13:56, James Bottomley
<James.Bottomley@hansenpartnership.com> wrote:
>
> Note: my signing key has changed from P-256 to P-384 but the new key
> should be in the kernel keyring (if not you can do DANE auto locate
> again).  I know you are prone to yelling at people for changing gpg
> keys, so I got AI to prod the NSA into thinking someone had found a
> viable cube root attack and issue the P-256 warning so you couldn't
> blame me for being forced to do this.

I'd like to note that if you hadn't been the crypto twat and just
stayed with good old RSA, this wouldn't have happened in the first
place.

Christ, people

And yes, the make-believe people will force us off that due to -
checks magic 8-ball - those non-existent quantum computer improvements
in a few years.

               Linus
