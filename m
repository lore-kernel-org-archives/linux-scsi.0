Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118700;
	b=q0XFtzDN6dNDlyE6fyJUbfr5fdo1HB58QAcGw0BDYhlRXqlLpF07EQNwBRxJicjRWvMj
	 lm+dphFqpFJW+0YB3WNQvyZropwPodDVVpC0cZcqoTnBYNhar4gtp/eQGO6FrvdokiAw8
	 G8HD9ojuY04zzJfXbTnXwdAc575DrMFbJf7uK/nPuie5S1MkeW42IpWwoPrjZztf+0kHB
	 kcbqcDp5/seQ0X+TkszHlreu2Nug6IFGTeDnLOS44qhM0TwUSBRWqdCHC3tSKcinYlhPs
	 TM4rw6HOb44pjLqbYK271bnVeAdj5k0HxAAG71f/KQSjXjXJ4F9Tff3ytA45WXyWyYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
	b=LEyM1TniT3QcoXGBsQNlEm/XTHg1CRqMXIbZjfP2A+Qve6pZtXY10wccWJxVkoyzDumk
	 GKlSstU+b4mUFAHghIWdcY4jnN2ZPAiiqeYrcIOhg9HHuT3u9QeqozFaomhrA6JU55+L0
	 TswNPdxB2DnGgIumzWSQtK9w5MuEKUgf9v2EuLSUAqXYTIHD7M24RMZy0uI6SfAL0gmAR
	 IlkJPsRDi2+mWGU3hVKFE7jnHtg7FlGCTIBkdpGAO9iwPBeITscM9g65OPKRvsU1lnXu2
	 8x0XsdBEQpNVH6yXV0YkULUMPHLkTDXqLMQA34147q0lcR/hZYtFh5G9Wyi5Zh+7OVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtwX2aAd;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5926A606A31A
	for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 13:25:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5926A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtwX2aAd
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c4cc85a315so1828515b3a.0
        for <linux-scsi@vger.kernel.org>; Thu, 24 Dec 2026 05:25:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118700; x=1798723500; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
        b=jtwX2aAdrLDM/Q0PwpkXjCyv3oSc33bKYHHhcZhQ6QTnT/G8hfwBgeB40mlAjq9kq6
         k9tsKCeb0JVh2sGK+IoYXuw7CObmbAoDzLypX9aN3zCYNW90HMwfhdN8Pe1P41WqUEPM
         vpGnOPYwZ1J4OvoCmDbZ2gJcv2nRifIh9efWVIvD7Gga0O/IsigQlCmVPARaNI2XfMZ/
         MwfMC9KZKmi9xhKXGWkt2lk/L4CoRpmSZhL/4Y8fJ1BbFir7rf/B51QnTuy9kfHQyvag
         5nID7SYTv4VR5yz3l9uK+7nMNz2KnMK3PzUXI7cb0lqd8Z6T6hiVRucSCU4auIyw+3gk
         e5sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118700; x=1798723500;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HDA1/2VBGar2ZSQ0VJ12MVWGk7KH71VQ/Y7F4dUk4R8=;
        b=OjEIR3s/bN1gM3dD7GZs8nHGL36SSN+fI43/h9GXJmhQRPhGV5cSIacLEiIvDKphCm
         k4ufvtbFejts3Dp9T8WMU2ioy+E2/e/x05UKvRo9f/rrtfAMnPhkBob48GzILtjwnz8M
         TYvl/J4sYLma1eLNe24rAVAoF8R6dshN6ubOiGGcm0IffpTkihgitwy9zlB6LSXJerQz
         cDYKY0luiob+Nvs5qpnMerdTRZiL8Dra4qCoRtdsZJGKIzf1/iFcKZ3WoF8IMpvJcydQ
         smevHO2GghMid/Wdk1+ttb9d32+f2K7b5KyAqX8Xle6ESx/nyzAcINIdPHjHkVPYeeGZ
         eBVw==
X-Forwarded-Encrypted: i=1; AL+hErElhUpV9Q45ruKkb77An1xQ0W8IfAcljUejLPWrHXEu4yEs+dzu7w+GbpKyTsrYozNxO4eLWuezy7Lh@vger.kernel.org
X-Gm-Message-State: AB4q+uFm+X2hrAmO74+iR31ie1wKQN3WvLxpLT6OlA+i7VxMxiQp3Rig
	6D+92IAe5q/QeIqyg+on899GQGSSb4HdR6RsmgTmkw8BOTQdAAxb4dwI
X-Gm-Gg: AZFdTZe2UMdQvmAy9Uf1yFNDX82IOLt+657h95++xkOZJU2o7+OZCvBeOu5WGSJGGBL
	/QHk9MaV218uiA6dgxQGmByCERpMWOVb7C2C1vRo0dK+vZJhZVVlz7PGNy0NvBIrqTrtUvyWhMK
	hspg27nwfhv5Lh0yB6NNs8uGmH1M78kyuwHbw8ERlWvhxBGeIxZugV7o+hLGDtGY7HWlCjxVwW8
	orY1J/LkR/F3+z2qrYkDDloYcrewKNn94E9KFM2TMYS5BBdE4N+NP0ymWkfvpmvMMihZMfiF6NZ
	LgvaLxiJHxGmzZ65D7EsciN4Hz028kWdd43qMdhT6TGKNQuPa0UqIOk5kSAU/3C/uhB3SO8Vshd
	zZj8A+3jb1ofxtDvEKMO67K1Xd9DGc/9hFW/4URSfFpPI4HWIFPhU5oZdFgt4HCdjtEAI8OH0LV
	cVSN6DsUcUmrE1q2sHdFJsjv9J1yJskn6AE8TBKMXojbzaDFAJqO7yXMG0u+AyAShB8QxCe3ZFH
	8ZuYYR3FcEwrVzR5O3zWznMnNX0CzWlcharLcFVmD1rb8QXFkyexwU41APVLxXZjM5hjp1ThuEx
	MuMyximJmySAyWMBPP1B1c72BQ1qFUyzrVqQm6E6CF1xcUrCA2IN4pyNzMw=
X-Received: by 2002:a05:6a00:1f0e:b0:8f2:32aa:2bdf with SMTP id d2e1a72fcca58-8f274c0ebe3mr7214626b3a.4.1798118699662;
        Thu, 24 Dec 2026 05:24:59 -0800 (PST)
Received: from [192.168.29.85] ([2405:201:a414:19d6:26e4:d370:f06c:7003])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b372sm13216374b3a.13.2026.12.24.05.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 05:24:59 -0800 (PST)
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] scsi: be2iscsi: Fix NULL pointer dereference in memory
 cleanup
From: mdshahid03@gmail.com
To: mdshahid03@gmail.com
Cc: ketan.mukadam@broadcom.com, James.Bottomley@HansenPartnership.com, 
 mkp@kernel.org, linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <179484870918.18018.12288622784632288336.b4-reply@b4>
References: <20261107093611.42311-1-mdshahid03@gmail.com>
 <179484870918.18018.12288622784632288336.b4-reply@b4>
Date: Thu, 24 Dec 2026 18:54:43 +0530
Message-Id: <179811868359.11890.1629482583997994074.b4-reply@b4>
X-Mailer: b4 0.16.0

Hi

can i get some review comment on it.

Thanks
Shahid.
On 2026-11-16 22:35 +0530, mdshahid03@gmail.com wrote:
> Hi ,
> 
> could you please review and give your feedback, when time permits.
> 
> Thanks
> Shahid.
> 
> On 2026-11-07 15:06 +0530, mdshahid03@gmail.com wrote:
> > From: Mohammad Shahid <mdshahid03@gmail.com>
> > 
> > During memory allocation ,DMA memory may be allocated successfully
> > before the descriptor array allocation fails.
> > 
> > In this case ,mem_descr->mem_array is NULL,but cleanup path tries
> > to access it.
> > 
> > Use mem_arr_orig to free the DMA allocation of the current
> > descriptor and handle previously allocated descriptors separately.
> > 
> > Signed-off-by: Mohammad Shahid <mdshahid03@gmail.com>
> > ---
> >  drivers/scsi/be2iscsi/be_main.c | 34 ++++++++++++++++++++-------------
> >  1 file changed, 21 insertions(+), 13 deletions(-)
> > 
> > diff --git a/drivers/scsi/be2iscsi/be_main.c b/drivers/scsi/be2iscsi/be_main.c
> > index fd18d4d3d219..95706b5db7be 100644
> > --- a/drivers/scsi/be2iscsi/be_main.c
> > +++ b/drivers/scsi/be2iscsi/be_main.c
> > @@ -2549,22 +2549,30 @@ static int beiscsi_alloc_mem(struct beiscsi_hba *phba)
> >  	kfree(mem_arr_orig);
> >  	return 0;
> >  free_mem:
> > -	mem_descr->num_elements = j;
> > -	while ((i) || (j)) {
> > +	/* Free DMA allocations of the current descriptor */
> > +	for (; j > 0; j--) {
> > +		dma_free_coherent(&phba->pcidev->dev,
> > +			mem_arr_orig[j - 1].size,
> > +			mem_arr_orig[j - 1].virtual_address,
> > +			(unsigned long)
> > +			mem_arr_orig[j - 1].bus_address.u.a64.address);
> > +	}
> > +
> > +	/* Free previously completed descriptors */
> > +	while (i > 0) {
> > +		i--;
> > +		mem_descr--;
> > +
> >  		for (j = mem_descr->num_elements; j > 0; j--) {
> >  			dma_free_coherent(&phba->pcidev->dev,
> > -					    mem_descr->mem_array[j - 1].size,
> > -					    mem_descr->mem_array[j - 1].
> > -					    virtual_address,
> > -					    (unsigned long)mem_descr->
> > -					    mem_array[j - 1].
> > -					    bus_address.u.a64.address);
> > -		}
> > -		if (i) {
> > -			i--;
> > -			kfree(mem_descr->mem_array);
> > -			mem_descr--;
> > +				mem_descr->mem_array[j - 1].size,
> > +				mem_descr->mem_array[j - 1].virtual_address,
> > +				(unsigned long)
> > +				mem_descr->mem_array[j - 1].bus_address.u.a64.address);
> >  		}
> > +
> > +		kfree(mem_descr->mem_array);
> > +
> >  	}
> >  	kfree(mem_arr_orig);
> >  	kfree(phba->init_mem);
> > -- 
> > 2.43.0
> > 
> > 
> 
> 
> 
> 


