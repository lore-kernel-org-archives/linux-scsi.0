Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233308;
	b=xaotHl4NmNP6TSx9spMjUjlnOhVr+3wmoUoPWEn+rjsLqWDnkVG8oWs64ZIvbwg5/9TM
	 3gVl7CW14h8pkPrQM/gKb4hn57EaNO3g9fRDC8wCx/cLByuhsvX6f2dxbwPwdN9JhTZ7x
	 gBi7oblLfmgGJH0VprArIWstWwI3fkshkCeSDL5mh+io2PUpsprhM0unb5sdq3k4Jyxvj
	 Dihkq8hG2hO3PrBgj7hbEP5QXfYEkoMLwyN/7R9S+eZwN11GdUynVCzMHWBZH+41pI79Q
	 n/vrD82W9jU80hso652/z717cTCwDIp5D36YWdSGzbLYzia/cHR4b12sxy/wTdT3HwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
	b=EkBvx1pTihnbHb16Y9MqBXZdmBz7YilaJHfeIUy8j5OdoxEz5TNWmytTni4yRxwax3rC
	 BtvM72mhP+nlWqdzjGeZBaL9lvl90aGBqZogHFj4TX58AMXtpDdb5HCGck/UV1sPRGPl2
	 VgXfO7bFxhCwbTr3TqReJ6QcMucDAHVCb7ftk3aifxXJJDCKcwnjYdS/NB8JT8eJa+JhQ
	 3rm/Jt/xrnFhwp5uzXSE40r7iH4/+R787VQADHrykER2ngvEesfqilEWNu06dO27Oq8gT
	 x8ocwPtmkWhfwUS5XNrBDV7BqlryjSQwkyGKeq/a7GoI/bJc7M5oyaKDXzjSwc75zzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68793606A33C
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68793606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-93f20c3aaa5so1085783485a.2
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 09:41:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233307; cv=none;
        d=google.com; s=arc-20260327;
        b=IpXImFOKmIDCZKHQZhkEJ6Mc6mFCPQWLck2rQ4RagHVjY/Hg14mugkWW2mqTUIV5Pl
         f9eLBmJYbRgSpAzRY1pyjkGRP1MMedgHbHRMVBgOfsclCqwsChzwr0EcoIvzA+0izVl1
         tTyJFYjhBFr3iDc7x+2q56IGfPrOF7yIYGVyKxUrcl0/8mAaEycD5nI2N78fQEWTbE1S
         F6yGr+ZulYfU265TQ9RsX9W+eTSbW9Ua2Qim3yDUcgyJedaLTVt7+ZrDK4vfDf6A9Ajz
         i/MpnTFvmzKBhyiMcL25ym70+2ZNnFyGU0af8CghMX/uhy59ItWCCwtuehZwbr97IjCY
         xBHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        fh=AqLaOyxorRMD1L56wH6rHIiUTRoTgz1CzjQjGGo0ESs=;
        b=AGJ8AmySuhoOrFZtLCQ/zzHYsqZAnsgDNWIdbcmBdfCpejsY99zjjG82Bi8KmyFH73
         UPfbspa/LuHNIkELXjg66LbV720LJELlY1/qnfgA6Mar9XSOYvfD6ZIXCGCA0JyRp7bu
         OtS5H+DVd51DcRO7qzqGe8PvLOC6FgB+H8ssc2nv7K0PdTbxQ2Ymo2fBQ40F1MYtkCaz
         gkzZZfjPf1Dw9pgVDaIwIVn+ZL3uICS8tOkINnQ+c9lta8cn+1JZ6mjmxS2uTnPRzqB+
         ERk6uq80iHfMckWVbWdWmHPfUTss7D6/UySKtYPypC1lDWwAPywHlwnmjEuvjSDlpR1Q
         /RoQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233307; x=1796838107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=XuVa3aM02VsA+SxDH8/K03AfRIrMJYZuZIpO3q1A0ZTdn92zWpEg6RsNCJOpZEKq9Z
         sYR9Q5ALe3Nn5JT3MY5aNOx08YK6ME/8n3BQs2QQ95UFlCbdbH8jTvxE39g58zRvrKjP
         VbIFZvTNrro40kdJQDktz/z4EjXacPARHa88OGvwkjm42edNt4o0YZczUUBF9GZDzawo
         syEcgeByXEEkUTHCpg171/t2Eow2E6JPI0kYzPz8a/ikX27xqnsXanSK+eR/nyu8d3XS
         bTCXQvbEY/taHxxqpBdhbZKeT7p6ic89ucnE9bCTNjcoxlAr7QHajkvCLRExqoIXM7gk
         GGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233307; x=1796838107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=Cj7hl6OUpi+Tbhkm3LMuIbokeNirAR5jMuKyKNzPcjAd1s/IMezZT7Vk9TXTGwVXV/
         r3/a0IQA7qXtIxorVVTTHB1wSszYxmrsQHcTn3dojAcoCnWlGBa/3rsQbX7ygNWth6Os
         68lNZw3dgUUoH/KfgSGgtzhyAOteZgyGqbfj3+yN1u3YZjcTT53Fbrpkjhcr3MNDAjLO
         P40DbKpyX1avfyVJeC+7bN3WsB08PHJsUed3Ur5rhg2NWxdEaxSWZxcV65h6JoXmdg/v
         nzKnPA28Yo3TsCJxQplNn50tq02s16GdM+Up0/QU58yY5KroY9OXK0Fd6+4/pJf8IJrp
         nU6g==
X-Forwarded-Encrypted: i=1; AL+hErFY57w7Xmm0b9gwzZOqmm72yy/Jd00Ds1I+riQfHCERtmCQX3SRAv25kTNwS15Ludxqwifq6c5gkOCW@vger.kernel.org
X-Gm-Message-State: APuU4Z+zcwG6xEfcn9jXQVrN3ftPIwXG0CQ9gHE5NG6IUmP5LwPWLMJk
	csHzLCuC3PVAOWi2SCMt0SPw0pYrnPfAq8uk+/2wtGvx7Ds8QU/109LOGCANeox4IuRrQ7Q7Ay7
	cm81K4W5C3/WjGFdDVCu+0ytnudoR/ns=
X-Gm-Gg: AZFdTZfT3CtwtkBcIMFdavhdZLDEYVOa/VR+g3CN6uJTC7rNtO8o80/tsZ9MDU38jEv
	BxDfwjb67LF/5OXYKs/UVIp3LNEaDxfHLmoabLy0H6RnOLxRWL8Omph8HJH91sNZeh0Zv52VWIq
	veEWvzxPVhRlVQ7/GISEZeeL6MLq4YXkQ77MVR3vTIFeZeGTTQ8maHA3yj3GOF2j/bqdRhC8gUm
	IFvffzs9A+mA9WmhoIbu1OomH6k9mL9m0yeltGAM1uwNtUUtmxh+xkmV5R/RiCyL2FYUJDTq72L
	vpl+IahYOPTfumRiY50ieaRWtnvr/NKUYxpPjxfruNjAsnDmJEoRDnVvofaV14C3/btjGeEkxe8
	zKCanstvGjlOJSg3UwNlLuLyIijb6rVTrkPvOtBI0U8c7bXx3aeojU+OzpkRkkW8uFCf0tRIyRg
	NukXQX
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr7052779885a.54.1796233307351; Wed, 02 Dec 2026
 09:41:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 09:41:46 -0800
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
 <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org> <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
 <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 09:41:46 -0800
X-Gm-Features: Aa3M54r3BNVOJWTzP2UFQBlD8JFXD8rQ_yFUSj65eZTI11dHxB3tCcVndJFvuI0
Message-ID: <CADjmwVWfQ6wYqY02JiS46yOUknVC7Mgu6F=6g=YYETxn+7ZrgA@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, please feel free to add my Reviewed-by.

Reviewed-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>

Thanks,
Thanh

On Wed, 2 Dec 2026 08:59:00 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/2/26 7:18 AM, thanhnguyentuan2007@gmail.com wrote:
> > Thanks for pointing this out. Your patch is indeed more complete =E2=80=
=94 I
> > missed the dangling sbq->ws in sbitmap_queue_free() and the
> > init_alloc_hint() failure path. I hadn't seen your patch before
> > sending mine.
> Does this count as a Reviewed-by?
>
> Thanks,
>
> Bart.
