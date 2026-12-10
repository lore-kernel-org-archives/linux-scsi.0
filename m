Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796899415;
	b=AvSDKMxW6FiuIymyzF6e4RSPt1GUc+YSyllOHxQwsVaKw2gWDsUh291BPHwKUwPvBVhk
	 o+ZVQa1XgFzI8lN4ruzBHT6NTqoobZ+7Zfw4RlHL44LjVObXwASSCW3RS9Dod1x8iBHlD
	 shgqcS90mObN8zaRfKGUdJG6hSNmQNN6HsqDb2SzG2JCQfqixZAsD4uatZ+KvZLjB0ab5
	 ZE6NkWTDJfhfEP43CtNTQqK5jry7qcDxsvV582eQb9Yl9tuIoyFIaEvyAKWH4Orvj5SIN
	 YEzaz4dNj0ppmwvOhqz+RUPH5w9F3nWNJiZHlBZCq5YaYlZFCTYYk97ErZaugLS47ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
	b=X+u9MTKc6m+12ggxp8Ict3T89XYdBk5+QztMWAVo0D9X77ywZ9hyS5HovOjIoekrqWcE
	 E1tVHGRtneOEC0MrHkJsKWysp6uE2IH5YEMj1ZWlgwv12Yz3PSwDeX5NtN8FGGlnhJnWu
	 1Z4C0z8KRajhFte+z/tU89d3Wwk7DAsBM9wZ50scoj0oH/+COayjv3tkvAz8jtezsXNFw
	 0hrGrDpxkBMRfetiuxhxaMQqaavmNgfHebEZ3CyI9eE8JhM2tQQ4pMEuRS8oY8aOYn5Ap
	 xXeHNQhD09UNNIdwDB97CG4VAaoluU/rWqaYtHms1J1yTnGr9CMMizN8dfc7C2Dl8vw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S64sBmM9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3FEA606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 10:43:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3FEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S64sBmM9
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb5e3cbf45so2603865e9.1
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 02:43:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796899413; cv=none;
        d=google.com; s=arc-20260327;
        b=i7YKOlUcTYDjzdub3ITHbEiPocRxFWCW0x6BXgLEtmyxFleEuUbtM01oeSirtZQEeZ
         3+4NehiiCYvI8TpphYIU1RxC1DWaErZq0wwvqqgWxIYXpZPkHBZs2E+2s9G03pCawX4u
         uG+nYx6LdrReHX/fPG0qddQzG7QBpQR6dhVYrP/Y1UEh9vjspIiSag/5FuvrSlUWWBGz
         mz9tIQnslUq3rnkp3oD/h2INVlRCdcbRxYT+awxhyjRvGXDAVoiPAQSJ7LlQkfnTvMtB
         g3YMNOTQ7PZ8brPuP1iDTBSTR7F6AQPmxhsj3XETMj84vNwkb2bsJXEnaMb+9ahJPtq0
         vO5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        fh=V9WkYzPsyLghVo+At8pl13EOgYAyIy/N0exeZUC2VeA=;
        b=INPzR1FGZD4JCKHoF0faF5k+wIr7WhWworx0t67dk5ywM22lZOiiKYTlmyw2Hm/gb7
         1iQ6ACkP28ee/fuGy/M/FNvFQels2TCYSYFvtg4noh/rcTKPfRQHLiAhW3DHL2CXQumk
         V7TBpRLCqRkg/0rX0Jefu3snFu9AyCmC0BvHb//EdAkRxSVPZt7dNZpGbt3KpLwIvz53
         vPiiVf8J8bG1g8fJFYdAsqKpcCGBMYsAQ/jKlUO8+VCgwHF/+ipfwa9o5p1bX3MzUy8S
         wNMzTbKzF9Jnlj/iDkKHzFwJerpTOR7lr6viN0K2e7rYvIZRgSfMcfbXyEYY+SlSPpDm
         HtiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796899413; x=1797504213; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        b=S64sBmM98QpD4uSYi9qe6FyCFoEBFdT+FuF6ua3SogqKNNT5fSWsYL+GOU+Y6OP357
         BoYU6s61y2hfkEqPdtXGhdtHBGpaoEN/fiurDHv8hviaJ2DVPSDV7NvN8VXweC92OwwY
         oOAps+hA/khspK/57Qd98RC07t8hzQLSEiOcwEjSgSmoErv1vZqpbuiIBF9KJpL4UD8h
         xtDR9vM+YheQRZIkmAVOFWhX1x/kKcoSFR0WNvQaQpwTdM9DQ4MmUuvA2UnBjEW0nj12
         hlrzkr73orepwvYN9ONE5PxyQN1f3i7vm/opBGJZztLGL7b0wURTJTXF36SF59dDhAF/
         Bt3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796899413; x=1797504213;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eF5Nr2LLi7p3J4GJxTHZCF9uco29aQitsSIOVci633c=;
        b=0AkEnrtJAGdZd3RHLVRAjLnNbivAPcBIjal9SyumMH5EtT/AoAiabse/GHnwuTxbGS
         mcANLqbkCq55wpvyvyF3krlwFef05DjFPSkkh5ngeRLj7lek1kEXYqHJmA3J8VOyOJMa
         2DtPfPGA5tfyZebjJIEtHdnyyBYbFkKYKBeTEAWgSVzVLK9C/fdartDU9q1on/nYIYS0
         7/2zBn7ps9sgbYAiiJo/BTMeP/8sRdSU8iZrBXYO1e4EjCOcAayCsY4JFXy75681rgU9
         RZD8jdY08+pz7J3Gl9VpoCY5u0psGeOvu5Li+IzhPF1uXtCf0T8qo5cXGVUuFQnPmuKq
         vaEQ==
X-Gm-Message-State: APuU4Z8xgfBiBd6HqDs2d+Pz4saWwuRQNPso6mwJjnyqt5RykqL7s5u4
	IBWuXW/s1a0UtQWP0cFY9xS0aw/Noy7jsDeOZbriTt9HLNSZCtIKB/1UjUsnIlFU7qkIw8XPv7d
	rIvAEBP+Q0uf/FTwy9C1b6ConqyLs4LI=
X-Gm-Gg: AZFdTZd6MT2MQKtPqDx406YxOiCj7Eo9I7vvnvlqxvaDzczCo9qjZuAKsBoKsFq4pLK
	/b5CIkHIHAsHUyqGvaX/EkxW73HVM5DHk1cx24Tskg9INHllKuMP0o7EVYfdCn+il2B9NlNs7II
	F5pbuD8KP2xHWm6vT3N1tJbWBZRMvA4fTpwWKLpu8L+OOG3f1w3IPR7IiIQmelWFmV4s+v1Lloe
	rCLxFd58R7B7npR6Nl1MN2xLsxnN6+HGN2OgagtSoIT0MFVraSK0Li4y8lUtuGdvRkw6irQAYHF
	j0U8K8KmHGscXGnnkrZDMjkV2Qgkin1VuvkmgZ/FqIl3oO59i4H7L+n1lcPYwDQgTHZe6j32MLI
	K5Wp7MfNue/qejJpDh7A3CxVUvFcMArtBXn8r
X-Received: by 2002:a05:600c:5343:b0:4bb:7ad8:99f2 with SMTP id
 5b1f17b1804b1-4bc11e2c971mr50822835e9.0.1796899412611; Thu, 10 Dec 2026
 02:43:32 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130092742.61003-1-ziyuzhang201@gmail.com> <20261208150806.3485-1-benj.saiz@gmail.com>
In-Reply-To: <20261208150806.3485-1-benj.saiz@gmail.com>
From: ziyu zhang <ziyuzhang201@gmail.com>
Date: Thu, 10 Dec 2026 18:43:19 +0800
X-Gm-Features: Aa3M54r3BYnZWGIvPBT0tg23UUpFV6eDpyTP8414v-MLcjyVaovXJbIhaOE0TeA
Message-ID: <CACPoYJwUSNi52dqRbLGWP42rQGpPtizm0OWOtYO--Eqj+4OEGw@mail.gmail.com>
Subject: Re: [RFC PATCH] scsi: aacraid: Fix reset_host deadlock behind a
 pending ioctl
To: Benjamin Saiz <benj.saiz@gmail.com>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, mkp@kernel.org, 
	James.Bottomley@hansenpartnership.com, aacraid@microsemi.com, 
	baijiaju1990@gmail.com, Sagar.Biradar@microchip.com, bvanassche@acm.org, 
	thenzl@redhat.com
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 23:08, Benjamin Saiz <benj.saiz@gmail.com> wrote:
>
> Hi Ziyu,
>
> Your RFC leaves out "a rule for when an aborted FIB returns to the
> pool". I raised the same question from another path two weeks ago,
> and it is still open [1].
>
> In my case a signal interrupts a management ioctl: aac_fib_send()
> marks the FIB as aborted (done = 2), and on SRC controllers
> aac_intr_normal() completes it on the late reply but never frees it,
> so the 8 management FIBs leak one by one (reproduced on an Adaptec
> 6805). The reset flush in your scenario reaches the same state: it
> calls complete() without setting done = 1, so the woken waiter marks
> the FIB as aborted too and returns -ERESTARTSYS. aac_fib_setup() then
> rebuilds the free list from all FIBs, so the FIB is not lost there,
> but who owns it during the reset is just as unclear.

Hi Benjamin,

Thanks for pointing this out. I agree that reset needs to know when
the woken ioctl has finished using the FIB before the slot can be
reused.

Thanks,
Ziyu

>
> In [1] I proposed two directions: (a) a scoped handover for
> ioctl_send_fib() on its plain path, freed once by aac_intr_normal()
> under event_lock; or (b) a series that first fixes each caller, then
> frees every aborted FIB on completion. A completion the waiter can
> tell apart from a firmware response, as you suggest, would belong
> in (b).
>
> Adding Sagar, Bart and Tomas from the earlier thread.
>
> Martin, James: both fixes depend on this rule. Which direction would
> you accept?
>
> [1] https://lore.kernel.org/all/20261124124758.3485-1-benj.saiz@gmail.com/
>
> Benjamin
