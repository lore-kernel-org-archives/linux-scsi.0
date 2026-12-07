Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610100;
	b=AV7af78NoimpnHW0ItXZlZfNbUqV5cjuSsXLL1zunkfeIjRfVP+9ZPo2FvtHAC6RNhV+
	 JpsWNxLpGt6R20dKh5BsY+17mdmV+FEBJaP7MIl4FvF2RoGCFVQPQmzGmNseLfZKgGTqR
	 Y0TMpguHRryrjmn94h4jcSLEcwcZvljxoaoWe3HEX9EC7UEQ7+Wa0a76ZpD9SflteSTpm
	 PgIA0jURw1eAqBUZD1qroQiz5Tia1ZAQdEuoPh4SuzLYc1bgESKeGsPfiMUW4iJERE6Gh
	 3kFXfZM4sNJh9TD08axQXiiT3eed+JMlb2rFKzgT8ARl58ZA/vlndUUZSQ1ylt23Axg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
	b=nI8/iBqjss79QlAWyWE1y5a25jcvRpPAG/paybtyIEkE3lsq/0YiKCDjU/GVY50qIPsH
	 ZOcgsSW8vT8eyVbByR/YBvOSbKpTnySZB7xsEz8CUvLnBIpkOnwhlJckHJHVlsAw05Ugu
	 ziOYW8YgttGNM0piSmjxa2IwAPmPwtDZL7teeEBvegr8g9K1bg8+FFxRvYyIoNhCUUTZs
	 LD3+cdyl+dacYd9OKCnrxK1t/MhykOk4V/K9GGBIGZxyXiJRB4UfVses63xDrK9P35ySs
	 WUFDQN4zBm3l4vmoY9BBZzq5zh1WMeiMCpeaYM9RnPeHofb8dN7ps2+/LgWYdVBNTcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L405GaEd;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B076960A260A
	for <linux-scsi@vger.kernel.org>; Mon,  7 Dec 2026 02:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B076960A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=L405GaEd
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4fb5d96b3so36641707b3.1
        for <linux-scsi@vger.kernel.org>; Sun, 06 Dec 2026 18:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796610099; x=1797214899; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
        b=L405GaEd8cM5sTmjInagwEu9AYh9IMXFsu8tbTUBngOppJ5zrat5obpZEyFhCvA/Ue
         sfWd6LcTuh0utwdPdHkUBa2Q1uNvDlmd57DboVSt+ei92yELvlhuoSG9oFfNfVSKv870
         vg8oJ+IdGFAebfQm9T3IAuWkMtk+jd+cLm1bQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610099; x=1797214899;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z5AqzQ/11tXYC5pea5yFrhEtpSwYRy/zqqWRfynvbwY=;
        b=zyrGSk+2hrNyanoSNQz51KExbPyfTJrPTn3EoHROYxTKwUiEu73lXcIme3SJkFY+KH
         +XkEhnQV9iMaEmFdBf3bDWM6x4t5l50n/hqh+w2bbu2RXrfd50rfPfgEVZ3vtkA9BEKa
         DvbzZnA7t/azFA1Xqn3AoEED1Mx85CsCX3jbU4fs1lZsanT0vGL2GRq/hBx5wAibFBHr
         77VyBHCdmg422nmbQRd2GV3rLBEaiuTjM+Cs5vgtYt2V4h6ensjM1ltbYCLpoevtEysX
         mI1avwYiSQlu0CjPm2UfmJUHcfmE2mZ2+mfX78NMtTuMMEo0LPjVvcKaueZ43O131Bab
         iZrg==
X-Forwarded-Encrypted: i=1; AL+hErHtJp7BOoPIhigFDQAj8/d2BBSKfXubTpqZwC5wfStCvLk0cMZKTGZoVh9Rx4LyPltq5+ooo4npasxq@vger.kernel.org
X-Gm-Message-State: AB4q+uFXQP1u7+n/4g1EWMidXC2q5fgaGd/u9egySF54lFb5MYx7rzIT
	Q/JDiLO6G+f5aMCoyoGywrb8sSRVgl2pHhDf15MC457yVSgtyvryNIMYdteBAkWzTn4=
X-Gm-Gg: AZFdTZcaXdphunTznEGLvbMMlvXS7Eh5IXv9JRcH8IeKVk1F8IDCy5r5axOqh+NVL5S
	4+N7VmoUMVIyoM9wo2/sCRmbamvJeNGuwRXqYmdzk3Hd1libDOlZ0BJZWoJjNXeV1FbFpqGIaDT
	BWV3eWVncx7nyDIa5zee09Yc51/bYH8HIloI2geCz6zGLwAySv/3jh0Jco4OdD2a/TDKOEoNF4/
	SNoY4NlfaPM64VTRKnwQX37ZQA0M+6dSvtJVoUovoUujj4KZuk/qj3Z1huoChWoMNEBsYcPOtVc
	Xj6P297bKCD3QOiwk60NXL6TEeCbX6zQMzNjftviAxrNNoqw/YD6UcQi2kJhRdtDoLmpMCU8eVH
	pGrsbKRVP9AM7Uhn7DCKsqhe8JQtRHhWxHi2XNSJI+BtxDwYfWEo61EOOqHPUO3faZZ0cjWExWj
	K82th1e8ymjnOcvyZmLfGpM20tEwHKxI/1EYUI4L+4mLm6LlpnfVbnA0A+GJ+ggWsFD0VBJt+AQ
	pYNJCcMI2/u4e7cYmNvW2N40N8jOX15wnNkFxRPlJJVSSoV9T7CUpeTqj8WhD9PzOizsCiBK4/m
	cXg9uTQqmXwE1eArsuBBC2Pf/Q/1dZrdO+LTggy5OdWJI6olFvv1nE/XV0reNUyaEEqKEv6JgNy
	L3TU/2ArHEjdtSqaqLymKKnH6D4miVwPnL0rvlEIBqRT1oYzOEe61DaKTK28s8ov6MRMrD0CW8X
	HcYP4VQUeg4LdS1v75esGyFXu2CTYUgEIucSVKv2G5siP9uEutmF8h92EzZs09RhRRiPfedzE+O
	/CaflaEujwgVbyVkycLuuk=
X-Received: by 2002:a05:690c:6e86:b0:8b3:4b5d:b29e with SMTP id 00721157ae682-8b5f614988dmr50635627b3.25.1796610098744;
        Sun, 06 Dec 2026 18:21:38 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0c084800sm4020309d50.6.2026.12.06.18.21.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:21:38 -0800 (PST)
Date: Sun, 06 Dec 2026 18:21:36 -0800
From: Chris Down <chris@chrisdown.name>
To: Christoph Hellwig <hch@lst.de>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
	kernel-team@meta.com, sashiko-bot@kernel.org,
	Bart Van Assche <bvanassche@acm.org>
Subject: Re: [PATCH v3 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	discards
In-Reply-To: <20261130091858.GC12202@lst.de>
References: <cover.1795967558.git.chris@chrisdown.name>
	<c4b1dd375268c744b4d72ca40c1150b145669c01.1795967558.git.chris@chrisdown.name>
	<20261130091858.GC12202@lst.de>
Message-ID: <axYYMFnmoihP0Y-r@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Hi Christoph,

Christoph Hellwig writes:
>This commit log seems totally disconnect from that the patch does.

Oh sorry, that's still the opening paragraph from v1, when this patch
failed each discard that didn't fit. I must have forgotten to update it
when changing the approach in v2.

>And this comment looks more than weird to.

Yes, this should have been dropped. Apologies for the sloppy version,
I'll check more carefully in future.

Chris
