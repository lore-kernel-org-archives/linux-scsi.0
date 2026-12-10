Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892948;
	b=5r3SmSNWlDLLbjBJJ1k9dw9PCQ8wQr7zlgBasoWWXIUM8no5k7/Wxv8JeX5xc+X0hW9U
	 iUYBsk9OZodchEl0g7VkAvjYDj68ZmYiDh/RVHu97VE/193k6r/yHb/uEstmk9LrJt6+o
	 3z+VVV8z5kl8mBxL5wdeiU29SudalY/MoGrAY17LmIbSFt5eVSQ1utH3c5gGtG3XLpDnN
	 JB3WBKOC3DUuU6kdZr/+82OQU6E4bR1iVa5kL/ekW19dKOKUkP3KCJsjL4QUjKkhpEwWy
	 S+YVYEu3QKTizqg5vbROpKUrT0s2rOVLba/pf3VqWoRMZCygCOy5B46Eu10TOUqC56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892948;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/Jf9UP8WGLGkwJE95G1q2sJ7q0FraJU1vkcgolT+meo=;
	b=tA1yhHwr8GhyXwKuR+ER+qTU2zOHsIY+k+v9XplKBNnHN0VNfO4OYir1yaHzTPLu9cgf
	 lkER2pGKdP8LVccDj/IiPhEuVByCLw5Fqe4sZfHOv+O3yf99yMAQklk/ZOKdVnOaiUQHN
	 IIcOYIKOeXkzhLsfteub902yWzC6UsC6qTAgJ4of3UDbUwYE6o//EXDXGQwo6mhqehjK4
	 wakegt82WQDVJZYb7FKPuR7UyNNherY4fH2PwvIxT2dRT+6x6wTvHkWh+c+fQHIEG693D
	 f01S+1eXC3+UMc5jZW7PaTvzEqUhjylhuuCcBwUYWKKYuHIlMqX7YyBq/vRRHyMvtBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=lm8v9tiP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qwRfuKai;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3607260A262E
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 08:55:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3607260A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=lm8v9tiP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qwRfuKai
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id B297C1D002E1
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 03:55:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 03:55:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796892946; x=1796979346; bh=/Jf9UP8WGL
	GkwJE95G1q2sJ7q0FraJU1vkcgolT+meo=; b=lm8v9tiP3qfpNC9amfm3wPgsbT
	yLF6p5jiaaMquoWnelGy5sHNgpAu+BDAUsKk7i9uCaJbNKJhpJRWgA3hUTkhq656
	/rh8XQPgXb8PzdCZ2hJI2/TxXlCeMCOv/3kYyW3gpAqJ5m/yIjuXLrCut4zWe5/7
	sz1cmXQal11ocBrPKs9WTOHCiFUxSlYODyc4MK2FXvabuN2FAeP+9aKdyrHhBEdO
	4KU3T+7gEgPFLSdEnypbSy825mdCjbJepGfzbSKIycL72oRwSUel+HA7lO1j4O96
	qhCZ0o5sR0BIeI4g6VTUmo2CFkPYZgl75mjSnYKmY2CP4x/qYTiacu3vH0RA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796892946; x=1796979346; bh=/Jf9UP8WGLGkwJE95G1q2sJ7q0FraJU1vkc
	golT+meo=; b=qwRfuKaiJONX6r8oaGM4xc+FhEK1xQfLJYJ4UWO2/V2zgcOVfE2
	NEo5Th4RNUUvkn2c0+6F0uMO6WR/MupMt46bk1QeiFkm10qG9+gCE4HmsdTJobUg
	v4MkVaiw+v1AHPsLhCtSL/7IglZK7GjMdAlGCyHttCesjYI+afFbl8KYbsch6il/
	QuOxjh/H6J1CYX//IsrZvNaovbolKaZWfCuLX09RJ+PwzoIVz+0LyXTbtwPQxpM4
	bkAtfMfPKp5cxb3eZ0Xu65N+K0MH1ZliE2SCG2H/njOXVtY/W5ZGSviRdz+lPtxE
	/nq3Zv6rDsT3adLVYpAIc4+4eML91PiHEeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796892946; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PGxpbnV4LXNjc2lAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Wlq9nNq7L89oo6t3RUkwC9cuefcQa7CFq2opCVHh8dJQaZx
	dg40XgMnFYRdMHItA3bYag37IngcKJef9hd/r5tkFqupj11KSBadMywhkVnKFD29
	J7lkBWUhNkOMXtuXIeoI1pbEigmEhu5XJhcUYe9JQZ2R6zBx4UedLrLyTdfxnZHO
	kOAeI8Va36kC6n2H5SHZNmODnE1VaP7dV1oAZjPHcNTMBPyKwde4NGukrU6bPeCk
	e/g9tW9EC2XYKtjzFXtwlW0XcYU1a2of/GJ7QXnrsZR6HqQfYjxsUTEwUiIt4zk+
	zYnbVKetRygp+AidwUZzHoqaOSpgRXLU06dU7Zg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:HaoDzB5xs5IWuJ2MJ0wfzctfna/hXKx3PKxBFlqSsDs=:AvuZ4EFtdeSngEA53Vavvh1WLmYMr0haeI8AR8TUn9g=;
X-ME-Sender: <xms:Emkaa6wlnbYWVf5SHue-XSR8LDTUWS3Kt3wXa2G0Ph1R2LkCAjX2EA>
    <xme:Emkaa41yBQYVEaLbqZPfHCNX5COA7znLbhZYJo8kiYxPoZlleTh-rsY0V4p_xTnot
    ggmR5X2HQMTTOEuuNkJV6t-9EZNg341zY9Do1krZXdJggoIbq8>
X-ME-Received: <xmr:Emkaa_9IVtz_9IB1nrWu59-Q9m5F2uTTxANW3G3yxZMq8QSevsjPq9MhHqURl3Byt_yxYGjico3TGOHbrFgrjPV6>
X-ME-Proxy-Cause: dmFkZTFP9XRj25FQqkSdUbc/iDxmG7xqDPS0vlOa8ElyzfWhn69eOi5pcxpx2pmpKp0emy
    zKOjk/4aMGRKY3UrVOkj5EFxKTm7wdroFMOaDjA7A/MCj7ptvl434WDqTOnVvbrKSYjc6V
    0MD/mjf0/WsfWg2EIcJVRDTCnKwp3Kr0dnazTIL2/2npi6/6f69rVNI1PvLV4UDsRNWSeT
    lwKZ0MH9CGUdFK4LDPzrHPfSJNx2ftiaR9eEUmSbMscihlHSmfgf4BXzgsAUyyabzXFySu
    nGG7GW4YtlfzvDrYDBPi8rqwa2vt9SJjmRPIY/zbA5bi8rKm4O8Adz5oo3AcKigZLLyEfj
    9DjLxfU8UwSUczWtJIu3iXm4WPTGt29KkE8CdYlA2JYTJ2X46kJKhOb+5ir+1QA7ffkXbU
    +CCEk8R083YtqKFq1/aHrQxEYCnQcwX+BKe9MF0oYCZDWeVfr87fVcnbLNCkn94mXik7eN
    MdPXZK9HS2LzNDrRRknK4OmEUxysCu/cinUs2UB9T3dMPV9k9sztGFOPOzrQ10psuzFfQ/
    NZsCavNDwDDYRhJXy6WYczo+EAOco+AjQhLKn/iaaDvuT9aDPXLhVG4dutzv/Z/p5duDry
    MpEFdp4zYTLY9lJlWM7uCCnwdYX296BgxUOQtO9VMlWwbfV3WMKzmeNzvy6A
X-ME-Proxy: <xmx:Emkaawrk8tDSkkGnN5px7ROnwkSuJu5ARJOo7SMYX9qx4eSVBmhPFQ>
    <xmx:EmkaaxREBJf8SwCeGBDOUFg0NtVrPMR0GS53LONOHUWB5Fbw-74G0Q>
    <xmx:Emkaa7OqDE6IzrEW_zileGX3VOkG630fBREU9wj4Ki2npmdePz4wYQ>
    <xmx:Emkaa3h8zPwXS9-3-PaUDOm4GSVZVur9z39ZRttOZEFa6_0HvpD1Rw>
    <xmx:Emkaaz4cgRUNS_WIyGOWtTgmhyPFl6OqUCA1U2lJo9CKnjER1coff6aG>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 03:55:45 -0500 (EST)
Date: Thu, 10 Dec 2026 09:55:44 +0100
From: Greg KH <greg@kroah.com>
To: Andrew Hunter <andrew@hunter.camera>
Cc: Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-scsi@vger.kernel.org
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
Message-ID: <2026121021-gradation-freely-84ec@gregkh>
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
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
In-Reply-To: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>

On Wed, Dec 09, 2026 at 03:58:30PM -0500, Andrew Hunter wrote:
> Hi Oliver,
> 
> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
> repeatedly in UAS mode during sustained reads. Roughly every 35-40
> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
> timeout, and is recovered by a device reset. Transfers stall for ~30 s
> each time.

Great, can you send a patch for it?

thanks,

greg k-h
