Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335921;
	b=Zll/kdkEISqdqnKT+PDT3DGJu2+RNuDHSD8C8aQoaN1bukT2F9Q90xch9yA6bMKOKQIu
	 cMi5cH38UDFnx/zbgttlXkekYgDPYpFNI2EZa/cmi8HWpxIIy1HL+9j4TeUEY3a4m6EQe
	 sQD1f/NHFHYm8ESTFnv2n28EU8620ci2akQWh012XF+Fj5/whxVOhpor8ubUUwtJwfUYQ
	 0okCOfJREL1ziBk07GdwfAD0PV1Ipr9NovTnlWHR25p7Mek3EBpgAG3rzX7pbPMfh1++z
	 nSiV/kKHxjHoY9Ti0rvJAAVFr+VyhhE5iIW504AUu7tB0QUx6F3MyQDaqYeslDkY+wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
	b=Mgk5XuyMDdLDZpK0TodjX7m9BBP7PLpxpX4ieWmMxgUBUUxWI1Wzyzb1Q3IOtSXwh04A
	 PJDcLY9dseXMtYwS1qzGQwapDqaIei9j+5KAkY243LhKQSW2z0murWapCUB9+X6GL72c7
	 R14FtgplsByzIiHGBFwj52fOed8BZ42T17pHaN7ebvmYDetp0/jOPyNIqN/stNyY3Do/o
	 LKKvkiH3yE6+gCp5GifApE3MLFcIo5bmlrYhDXhMD69jL9ucNn08Q+iVUQ9qvrCx3afGn
	 ZFtTfiCJ9xKDwwOlzlXAOdM8sSeiKe1qwaYMbz66+vkN97yPtlvgBF/uj0m7AchhBhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILb0vybZ;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C33606A69D
	for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 11:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C33606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ILb0vybZ
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71d6627acb3so403866eaf.0
        for <linux-scsi@vger.kernel.org>; Tue, 15 Dec 2026 03:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335920; x=1797940720; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
        b=ILb0vybZBcf7Z2Ip2vgg+EraTvyE+tL6xczDCxdP5/i0JW+RGYwGzw95Jp95QqlhQc
         waI7ohNmnT2/KLbJbyhKDVHjK0EYPM6IgaXYCfvljwItYjN4Y89GN2NHDALT+tJJOAAH
         63/4cBTijFTNBQ9opfVeBKwxJTv2rb1mdTkbB6OWAYJUgo5AhhF5FEEPG3HCEcDKMXre
         XEDtGqJpIxtmLFheGOH4IP/UVafrRWW2qfx/vIT2k6DHf23OYMilwaLAFm4pIAo6P2EC
         A+r3ZX2A1BFQmL2Qx9e6pETe49UFMoQYO7zR/WL/rBr9YEvD7T6VnanpXMqcd8Xr4AU4
         VbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335920; x=1797940720;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UzCba6ix+rqeHJjcvkRI7+XCRdgLke73W2LH/f/LmE0=;
        b=1OeXs6lqMf7q+wQhAgdYXEFzwiMJd7lkwzCuGGMjAAyeRDy60D8YYndVro3Koere13
         Wws3m6fR9SmWCDE8UJo+i97/InQYU5qaehyVSaAS9KUWhxi0yoQEv2GeSM2Jpo5FFxA6
         LdbfpAcpMxQZvNz3HHcc5ac9XHqTTbBjLwsRV8RGM/EaHu98MDeA7Nt6ZO94H0Oiglf0
         EG/KhuEpIBTD/yxByGPOD+mmk8ImgFB8uEfrNtwdQTS62k8nYiSBiTEYX6zKDsFyQ79f
         jbWLDQnIZXr4wRnCo4tBnPUYd6Wvm/Z4UenX81Mh3W0LaoKI0lMnd/qaKQIqyRLr/9gI
         Ifig==
X-Forwarded-Encrypted: i=1; AL+hErHGnxWNHGdidjBYcKS8u8RQ1bkkpyhhgUN1rojTwQSy+Z6LoMQqFI1k28SI45SD0VA70YqitXagIrzm@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZYlEBwi814WZP1Jocgq1Vhmq80/ky/g3bAY5MkJfwN5bRn4PT
	FAaqIU1K8JyISNFe/6RpEnbUWKT4NpAU6rjSHNW39+kzIkAWUaBvzbuc
X-Gm-Gg: AZFdTZfEZb9dIiCcWw1c/pXNR1NQh2uK5r9/IwE/RgouTYuGqCtu225JiWZKnidd1S9
	qsrgVqXAzjlW8fwIy4YPDLV8I3Df7EJ+PtIPWmJMhNQy4oeu051jb178rwicgljohRojLQNjpwD
	mcsa7Fkx3l/QrQAqxuHen+76qYCEKZ2boZ4In9smVfAO/9lpJeJfiM7Ms7MDXzq9rmeHzRB3rtz
	eaATG9rfQ3f1QYG/9SrogvIj8ZdEEpgXPCl6yhV3GdLIz+BueWUbsNXNBYZFnO1QscNY7ELN8Kj
	bVbX4P+UbLQx+SMDIxZGUPKiw5gQWnooeQLT+mxJfZ7Z6jjCpSP6qngct4ozTw7W1rpjIKY+8r5
	qw/8Cz6Es9KVztYGXkZFAq0fySaCcPU4IMbLcmcviozV1jBtN/IPIIylkBqk/xhSej6O1Oy9GbN
	pjWpRaDE6UjrrrstWR4tdWzRgkbQOWSLCilAtKhod8SIsnYjSvQffQNCIb+qIoHBfmbTqpkSVos
	/SMa+OUxdlQ/FMIsFobVu5hEeF9vA6ciJDTSvB09PhLcnvQF0FanLq8UpmQ2jJ+8mKOvBXnfvAt
	KbDqFW+G3AZm+qnJ77qUcDsxyiE6WIHcWyGwzou8Ynvl/XfKVMcsfv6mzX19j6U8gSFbkFMXBJF
	ZNEzotSxv+fzT+JoNozFU/yRT494VhWCl1DrIumbXfcsupNczUG/vsxU=
X-Received: by 2002:a05:6820:4ec6:b0:71a:eb63:f390 with SMTP id 006d021491bc7-71dfa20378fmr1365665eaf.57.1797335920314;
        Tue, 15 Dec 2026 03:58:40 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71dfa2d0271sm1478965eaf.9.2026.12.15.03.58.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:40 -0800 (PST)
Date: Tue, 15 Dec 2026 12:58:34 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: John Garry <john.garry@linux.dev>
Cc: Bart Van Assche <bvanassche@acm.org>,
	"linux-scsi@vger.kernel.org" <linux-scsi@vger.kernel.org>,
	linux-block@vger.kernel.org
Subject: Re: Hang in blkcg_init_disk()
Message-ID: <ayErajUFlZxcgFU2@fedora-laptop>
References: <fb203299-8103-4b81-8703-9ea8a1287a54@linux.dev>
 <e09097a3-e5b8-4045-891f-fef6872d756d@acm.org>
 <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>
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
In-Reply-To: <efe9b37d-144a-4433-8ec5-02af1885e74b@linux.dev>

On Tue, Dec 15, 2026 at 09:19:37AM +0000, John Garry wrote:
> On 12/14/26 17:49, Bart Van Assche wrote:
> 
> + Ming
> 
> > On 12/14/26 12:42 AM, John Garry wrote:
> > > I'll continue to check, but if anyone has any ideas (then let me know).
> > The opinion from an LLM about this issue is available below. The
> > patches and the reproducer that the LLM came up with have been attached
> > to this email. I have not tried to verify the LLM output.
> > 

Agreed, dm-multipath is only a guess. Anything that still holds the
old /dev/sda across the unbind is enough: an open fd, a mount, an open
partition. disk_release() of the old disk can't run until that goes
away, and sd itself holds no gendisk reference beyond probe/remove.

The fix could be to stop using queue in del_gendisk() for the old disk.


Thanks,
Ming
