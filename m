Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796224736;
	b=DzxC+WpDELT0I4lNznRBYW2TqQiCNQ0Xo/tA6ezn59PN8b6pxJqoAlR30ubYe/QT1vzQ
	 bZYtoARXWaPRd2zLsUJLaa79gjJzCJ9P2aclU+iaDbS/ucacZoExjUVf8cLyzRvPCmjKU
	 dZmET83ny0SmWo6PhQlUUm7GM0FuxSP+6gpBfgNzXiufOCkLKkWsqzLzldMRgejj68gKJ
	 RZg9ua8Ou0/VohFSFduzvveSIWoCA/5GnaSkGn/vlagu0xrVlXVOI3e/LhQyZHrCIFETr
	 /TekhCCdWBGv7TWW8ygp2bFS/cL3rvGunqtNYnS5rxQ2YLDuzye1QWrg7FC7Pt3QnTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
	b=Y43DI6+nL3uGAY61U6GgNwH68E0wBi5hVdJLNLoxNL/ckIrI1iyclbfGs+uWJeK7edex
	 1Mz6p/UELBwWwiJwdFRC/uC+8Pjj7/q8VantBXGfH+erTtc6PWz0t1jZb/QQBhEBQCNif
	 gRWu/A+GaJz4xP6mGzyzbJe55AUBHZdNQNb8NQJVcxFffiWfuliXmvGvLyaqoMhGSNDBV
	 LIaSELlI1at3HeIWnxFaNE9gC3JevgkIRzou2xcA5zwU7r8p4CRprYJBkapEhJMnuPtkH
	 gxLyEzo8juKPaxcReXhFdu8Dua/mpuOxm21WLktp8eLcZb9KRxZvGH7Bla2BCR5UbKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF;
	arc=fail smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E30606A685
	for <linux-scsi@vger.kernel.org>; Wed,  2 Dec 2026 15:18:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58E30606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JyN1meaF
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f20b304c0so1177093185a.3
        for <linux-scsi@vger.kernel.org>; Wed, 02 Dec 2026 07:18:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796224735; cv=none;
        d=google.com; s=arc-20260327;
        b=e5rddrxs+t4xMm+sY6lEOXl5S+oy6QVj1m9L2Gf6Tbj1fK4I1nkPvNS7GSVleoZnx7
         9MitBtN0JUekHjpWMA41ex7o7wSbTXWbWHdyIOgr/5w7SZwv+h87Z767SdE/vI+tsA5j
         LqroNaOJld2upf/lXiI5IPts+YRv4FQYIcSbvI4NHFu7FDe+MFvoATecxonPua2CE5pU
         wcGRf941VXKh40U16ojq3e8tuXtOuaREtpTBrnrUt4zgSugA/eXTscUTW7vzKOrjQxy6
         jZ55pBO5MTItejwoX7lfVbrcXoYl1s1HTE/p0VdNj1knkuHZJv3iy8U4Ekwqm4dGbFVg
         w6OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        fh=5kX+Q/4zC+K5UB7Jh7B0Y6Q/70azDC+kUM91NXLzwjI=;
        b=aJ/606GcfMkhgZ4HMuznuW0CYN3gZI9vjz67eYaz3xPbnTP+fBtLpPw1nkKF5F7O1Z
         LrRDzrn14Hi5ylizeV0FrMhrEuiXC/Ki7/hqdqRsew0hYv3Dw2nAbhPjgE3mBk5klMqT
         au5fjxFhu0GQ78LQYFxxgdV6AVnOdUcBxNw5piT4iNGnRjaL46dUXs4WiDdyYFXTPxZY
         NRR4hY7WryveUPk9pYm4sy0+Ta7AhY3+/8Eqb8oWcFWiANoGW63SCtnH2SJUklzvT3Zm
         elfyI0BwPn4E33A6+miVYoqgNaoRFchvRCnhDLSWjxiqfuYNBso07nnXOQwkr6AGzSI2
         ft2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796224735; x=1796829535; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=JyN1meaFEYdekoxCT8sUj3JLDgGdTAjn0UD4al/TqyeZfoUbpZC6qoTrRmFTQ8+/vq
         uQ7kGmVux0Qic5hf/Tcus+xknFmwwqG+YceiOc+G+yo1ElBhNCec1n+9lr7bqvTOQWaM
         /gVTefgaxZJqd96La8Em2XyBo3A7ErWy1/6dsz6z8w05Ou08fKYeT+8ySeYOwWVOmZwI
         ina1SXvBNmosrxlalTxDj8IyKadsJd+0OBDVHGwAfz+m/QV2JSCXcQlYf+QSGAsewJnH
         95xg/xLyytvNOTpA6fJ181oBUhx/aGlNq9cMT4NUALmMlcabGBTwPS/T0XWFPTDLytVt
         4ATQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796224735; x=1796829535;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i2URE9wasEw0qgAAlOkVfxeATi6IFEYu2lwDqE7sR5A=;
        b=aAequODU3DpdeJbdA9V3hF8E+MLPEAFdBNXi+BJIg2QbwDCJOyAVZO9XNmr63kbyjD
         erykoAW0DuT+zClVI99d8d/OCK+lmhNVVBUec7LM20AjVLf539j1pTl4JKdUGw8ncYvd
         +ZHFgCPfqy5e+taIfbHX1SwuhCX+d5b8B2CQapq4XjwPE/9qMyXbXo2MvX+Ge8Gkft32
         8lFhpb59zKi9lGRF6f1r9I9pNw5o3g/Wyr+KFAAfiKFPVEKQpfSZBLaT74L1rtNXyEAS
         lHXyiYcbosOwNfLynCkWTDMwoh7LHFG1wYEnNI0foF9IfsYTjqsE+wr0NSWbEPEQVzvb
         fg5g==
X-Forwarded-Encrypted: i=1; AL+hErH5NjTZh7cdShuRV+s1QJUOm0YteSSIlDNQg9mP3/FohVVSXqA1EeCm3/kPU6NqKbTZo96ZZQUkmYbU@vger.kernel.org
X-Gm-Message-State: APuU4Z9TkahuTxzi6kuEyPhfslI2LPvKVkRqmgcLSkZjWwHn97V8Z+6C
	jInyZnUy+4xrewdiRJR5+Y8GtQyZD82gWoZieW3U7hHnKKFeoMpI+ArumbmbXQc9SJqJarPb76c
	GzIi4tcna9mDi7XbBuLr34uvx1mWJeVo=
X-Gm-Gg: AZFdTZcfokUZGHHef4P+tGhSPvq6NPqTrfLRIX7/gpfP6LZlBiDmu7FBTrFLBKRv3x+
	/IkuZIXumxDYTvOCQbBmb2MSeI06LKP03DjetT648aC2vAsSBl1K+pJhiSYvT5L/7YfoSHr48Qj
	3KInoOAF8XECCq0Pe974oAXzRSzxWC7+hncO7iaXnU2KnPzxWUHmmJEA5iowiYyXcXEhX1UOuSG
	wrG5P8JWENnYNxst7BitC4WC6tQTcOsIPPhdZHZ+urfPn3jzS+ItTEZ+DT5wEn0LtsvCLMegjJE
	kzLICZ9Z7fIIkmlnULU7HqDfsRHP4i9YpouStQCxNyzsMEAMDqRT2zGEfUy3tD87gD0KfO6bZh1
	rbHKEFB4MrjvaQFEfdxwQYmNqFcsbAE+q1oRcq4cRec276k5leNJW1egfv0nxSnVnqdOA7hIKLS
	KCjxfdBOKV7mQ=
X-Received: by 2002:a05:620a:40c2:b0:949:5db7:b32a with SMTP id
 af79cd13be357-949ba9be85fmr7395258785a.43.1796224735428; Wed, 02 Dec 2026
 07:18:55 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 10:18:54 -0500
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com> <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 10:18:54 -0500
X-Gm-Features: Aa3M54pULijQ6pC4Rbj0yt-yRP2HCr0nunv3l445GPz22V19Z4KupPAY4-gIHro
Message-ID: <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Bart,

Thanks for pointing this out. Your patch is indeed more complete =E2=80=94 =
I
missed the dangling sbq->ws in sbitmap_queue_free() and the
init_alloc_hint() failure path. I hadn't seen your patch before
sending mine.

I'll drop my patch.

Thanks,
Thanh

On Wed, 2 Dec 2026 07:02:33 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/1/26 8:15 PM, Thanh Nguyen wrote:
> > diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> > index cc7ad189c..620480e33 100644
> > --- a/include/linux/sbitmap.h
> > +++ b/include/linux/sbitmap.h
> > @@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct=
 sbitmap *sb, int index)
> >   static inline void sbitmap_free(struct sbitmap *sb)
> >   {
> >   	free_percpu(sb->alloc_hint);
> > +	sb->alloc_hint =3D NULL;
> >   	kvfree(sb->map);
> >   	sb->map =3D NULL;
> >   }
> > diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> > index 4d188d05d..59879e27d 100644
> > --- a/lib/sbitmap.c
> > +++ b/lib/sbitmap.c
> > @@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >
> >   	if (depth =3D=3D 0) {
> >   		sb->map =3D NULL;
> > +		sb->alloc_hint =3D NULL;
> >   		return 0;
> >   	}
> >
> > @@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned =
int depth, int shift,
> >   	sb->map =3D kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node=
);
> >   	if (!sb->map) {
> >   		free_percpu(sb->alloc_hint);
> > +		sb->alloc_hint =3D NULL;
> >   		return -ENOMEM;
> >   	}
> >
>
> This patch looks more complete to me:
> https://lore.kernel.org/linux-block/d8da37180d44f60c0d4345683bfa2e3a2cfb8=
335.1795999192.git.bvanassche@acm.org/
>
> Thanks,
>
> Bart.
