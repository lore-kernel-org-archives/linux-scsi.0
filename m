Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490995;
	b=QgByrsk0mMzv1kOaO2wA0Faqts1eF9xRWp1FEYOpwPc19btb6WCgtDZc2qaVcxg+65zd
	 +hu/P17/DXLfDe+5XOGAHRhafbvA45aNTL+OXpfDz7Va3U0Ja87eciC9xNfUMw9/vcoCN
	 2oLk3Q3EonFTlBvDpQOXtf5dkADtcv1DxjiOOzqYcL7R1fBLLZFrJaxR7d5soUi1V87ER
	 DJlwIIZmIRQTrEikvnhj+hbdZe9TaRIYp2QMqa3nouTH95DKoh/9XmeQ/V/ZP5M2RZjNi
	 PMkQUUL5G1D+BLPSRTcJtpvdO75bn9bdoy6MoLILmWJiOgYgvV8n0pXBtVvwniNlA3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490995;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
	b=CEp95DmLMWUGqYZildW4gs36vD4PIKYlpg+F3ztzOJSLlmj8/wXIBjeYWTwjRNWvJnmj
	 KIQxbXSKrbSo2gipHOVh7bRVOn/6t4ziMXE0ewQH+bDI8Oo2GCSem+NUifg2PoYgyM4jz
	 EXh7GlFLfFVt8FaOYK+JA+nehYtp6njBPSO/7B8T7zbBkcsJIjuVL8o+k8PfeH2DKhQ1H
	 6G83wwBsKDK/z1ZCKARBEwOI+AgOhX5VgyNtUdIPqQKrPt8bkMNAS+64RuwCG9frpTgd5
	 fbpLj2tA9FgoavXtfA20kJxnATMzqqbijDabXIbAzXOhEP+TiRLkttWRdm0gL9i0WPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HOVJJcbw;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E369A606A335
	for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 20:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E369A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=HOVJJcbw
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ca0025c1so881464866b.0
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 12:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798490992; x=1799095792; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
        b=HOVJJcbwlBigacc9cYIk4n76Ee2mqY/05CdRcWUsUTvQy+Rx6M6qPpTJevtaHoWtRC
         JKCVgh/gUbrDPhbC96JTngh0dbSdpK6vurS8geEt9ex7Fg1efkl5Mr38Co/RGhYrYwjK
         YFSVRtnvkiehdMaL3vbRQWaDyGmVjM87tHo8s=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490992; x=1799095792;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zno1Aj/RuTKg6GNpQhylw8TuDxeqC9KX8K3GHedKrTE=;
        b=cZrD3nfrmXfu7EViy1MTbht4udCFajul7cdDDDbTtXRMu1oR4hOsgni1J+F6fY8KGW
         qaKU+fOEK5y39w25kb37SYyk8nGMG95l2Ctniyjrvl/C2/363ZoqbjHG0Il0wR+pxL0w
         3+Eo0MMG3UGbwnxM2mSoR5HHnJYD2tomlSn/nFapIMQ9DPxUBHhniXnVF7NwVaHvB+sY
         802MjeX9YGwKCLXjJwvKqlLPckZ8dlkuRXOXl8eEQmfDpFLRRDMZr795VtrhS2Jzk06+
         Z/8mhxQGW+G61ewj6YFN+3GpggU6fyY7Xl6PrDgEHd0Mjgv+hhw/cdp9TE5gVtwPtuH6
         H1lQ==
X-Forwarded-Encrypted: i=1; AL+hErH67lOoNVKpMDC0lI/+qKIIXFRz+IyRiMg0L3Dq+1x9ozxdq3cYBOplFhciRIDI4N6ksxwamiBBZ6Oa@vger.kernel.org
X-Gm-Message-State: AB4q+uEVEDyZLLfZRAzkFIqjKcJGs3gD4uqGqDcLSQF3y9+hcN80LMgM
	aCQEdsS9QC+tf0WUDnyaIPzjBMEkrczzEvQu8LVxw1U71+sDTbdi6LTAEN7B3UbYtTd4Bm9uW+4
	s5UMU+IA=
X-Gm-Gg: AZFdTZcGj139VwaLVdudRqbfdstfLyCKOhtCwiywyQifWvA44fJeYhgZYFj6CKgUSo9
	8PDZL21DWyP5p0fL9RvA7lYEhYrcHFhg/H0G1ygUKfl327rft852DUk/XsdaypywNpkR7vxF7hT
	Rj+RyGtk4asy0c7Qci2Q4X6ozrXNw+oL7rdgSTDla5STNR7eeL1+5Bt9s+q6F3f2LncwcrimNX7
	AXGbPxZZ+icEhr2eAgsuUnZ3W3H0t9laAxPh1NKGubF21SbCox0U8ljrW8mhWz3aiBgdGWGnXrl
	2flkIXGp6gzDk8w86fmuDv9hrfJfx5fXmWON/99XwexHydbju6Z1LmCR/cWv0NaDJwAPZZX1t7j
	mf5spEaNBR34UT3p2J0aFANFmsgDi2+/WsiLFJd7a0b61ThRaxtG3gNMlYsbkNm5e74gcS8EoZN
	6IZB9jgAOeCXqvfrBMQKOaVogdnKILbvy5WnK6uMvhqcB4WU2eABSPfgbHuDT2Qszps44tjZwHI
	86r/IwpDLVOuWtWvEafeSskuy8Xxejq31TxeK7g0eontCW8rnw4jzyyQbrxJxJgJXf+8/B0O4Jc
	wWkiABRy4ChXbskxvckcKEPeq6N4TCiCF2/eVfxIzPY1dl3xI4/+nUcWWY0XEvrbNF/iGS2PIYx
	PIPSO3zjZhLQcanRGUnHP3YSo
X-Received: by 2002:a17:907:3e99:b0:c3f:c878:7c1d with SMTP id a640c23a62f3a-c59ea7d3b51mr1300613966b.9.1798490992269;
        Mon, 28 Dec 2026 12:49:52 -0800 (PST)
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com. [209.85.218.45])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca67esm818297566b.26.2026.12.28.12.49.51
        for <linux-scsi@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 12:49:52 -0800 (PST)
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c59a3761303so862304266b.3
        for <linux-scsi@vger.kernel.org>; Mon, 28 Dec 2026 12:49:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRoirGXuG/N2xzCnccjfkQWp+Vu7ZJUNu/3TK2FIqB+f+D8Jhh7uVeyc4THI9q1jRSpsaiOMwtSlyv@vger.kernel.org
X-Received: by 2002:a17:907:9408:b0:c56:397a:cbdd with SMTP id
 a640c23a62f3a-c59ea805172mr1391872366b.23.1798490991832; Mon, 28 Dec 2026
 12:49:51 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
In-Reply-To: <4752c5e1559c67dd17e574a69055b11af39b6c6e.camel@HansenPartnership.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Mon, 28 Dec 2026 12:49:34 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
X-Gm-Features: Aa3M54rRcj563cxATNrXSdFUfhoT3HC7m96--hjKDDoYfJ7tiSYQIDAvzoQQGHo
Message-ID: <CAHk-=wg7_XYxWz6au104XOffJ77exZHzSaEsMNVcgWXYW2VOwA@mail.gmail.com>
Subject: Re: [GIT PULL] SCSI updates for the 7.4+ merge window
To: James Bottomley <James.Bottomley@hansenpartnership.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-scsi <linux-scsi@vger.kernel.org>, 
	linux-kernel <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 26 Dec 2026 at 08:51, James Bottomley
<James.Bottomley@hansenpartnership.com> wrote:
>
> John Garry (29):
>       libmultipath: Add initial framework

So I've merged this, but lib/Kconfig seems broken:

+config LIBMULTIPATH
+       bool "MULTIPATH BLOCK DRIVER LIBRARY"
+       depends on BLOCK
+       help
+         If you say yes here then you get a multipath lib for block drivers

why is it screaming? Why does it have a question or a help text at all?

This should be purely something that any multipath users would ask for
with "select", no?

Anyway, I merged it as-is, but I would expect this to be fixed.

                Linus
