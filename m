Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980337;
	b=NPsIQUPlrllNXbg35HeR8cLUoBQPuP9bcQriW+eD2MyjHKZ+jncaadUUc54AI3hvPqPx
	 gQ/S39kNYZGucfHtz09zUI8IOsSj9Dz7JAJqQdINJhxnnSB1YV1YC9uXcRzBtru8JZXEm
	 Cnt1gSjL1swpMaUE8qBO54QLmzgqfi7wESeqZUIt7jhOnuX+eCoutmBW6/8IjI8N6y7sf
	 bb+b8XrJIOd3sY80Tr8JKYz/RmUk2059kP2NgxZ2eX/LMID28kd6V5A26MPwQ8mHkVMEd
	 Klbp7H11dGxpJixJ/8bwc77LfnC2DeXNIEe05BgbcyK4EEnE3S7vhY4ickB0NI0cq5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
	b=j3qvPgXBtcSCQJoRh5TfiQ3BR9Bf5Li5KPdNmlyemHKa/Zaoq/Y0Nn1MuzbmmYx4i4SJ
	 RBbzKZ0u34zqw31m7E4vp+zlLzkgM4Av5LoTYHM/LYhzomAWGfqfD2aM5aYzi6zsj1z1i
	 XAwfSnK6Vfcbd69dI65JWf4wt+bHJ5JiGGoL9TP+ZrWtcBG5Fi8azIz29/3QCCS7j3EbF
	 vm4bDHsa/si4LBSrEM779j+L+d+8tKI3ePnYFoes5aTY93RfQWavB9tFOrSaA2kApjOrc
	 C1drPtPEH/dSopDxIL+gYqVjsrlWMpt50VjOvE9Ll6p4z1KHEkSBZM3K7WHZ1QQ29Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qRfGqGsa;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F350606A325
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F350606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=qRfGqGsa
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67da564d9f2so12400354d50.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980336; x=1796585136; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
        b=qRfGqGsavmRfVRFpdYo0hnfhqUo0IFFgWTxEstfFP7HAhlw2bF+Naygp/xYhmsjCTa
         IspE6cMTPwUstfXH2lP60C+Aj6xVNvBopnMNLYA7u0GPbyUKlLmygevKaWftEPQJK8Lx
         pkuSMnw5Yo/bgezLbzId5rCs/ER61HOva4qnQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980336; x=1796585136;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LrGeTAksncebO6Fczbi2K30eK0BPuva8shne7eYL+GY=;
        b=E1FQ00E9gCz6Pg4Bc1Ek1F1aqmKlA8KPNoXzpuzZwBS3gbSkRlFxM3snX2qxVcRqQJ
         Oks0ZttDuYvV2bjJhzyV+kS1DSONgu4WJAFymrb20JqP61ih/RCaqw1zPdDlI10+LI5B
         U9ioxNC+aiVnjC5Xc4x9wlrbNGiQgOtn05IrzbmbRZlWKxA1vqBSW1C7EIS1hlyp5Wt2
         t3xyA+IcHw1qwoSIW1El1qhp14p10S0vFrGnpU/MWA874zCR336bD9OYP8Zq684wl0yw
         QlF5hqWIxUpVtkAKvC4EwmJJJuZ2g4ER2fsTf2ce6Kvbo7hyP9uZ3wKKWGYiD4X8Dyjb
         kYmg==
X-Forwarded-Encrypted: i=1; AL+hErFihDjkb9Np3iA4yBjRIvYuvlZ7GjqhrP6sI9DcFKiAItC5PJSwd3ziteZaLQdi8FKN/f3IExCfsm3G@vger.kernel.org
X-Gm-Message-State: APuU4Z9U+5nuzek5LWNiia0/u9gtasVzjvF/dn/TjKEmsgb6BQ2+Pplf
	DISPiCa5dDgWv0YDH5mALhA6cLcHz25Wg7Cg7e8B5GbwJm8j8+9mO5psKrnVg7QPlDY=
X-Gm-Gg: AZFdTZfHp28CIA1FDQdHaEnnKEr2DR2KZbQFoBX7yM1Tkw1/yYHxUWTztIA1CmRI1Er
	3A+bHCbcqtTu0vHIZGJiffwjWA4qFAxy8LEA/U773+kVTpQ4yvdE7dS94eebbD5VkBnJTzKrlf5
	8cWGYn+Bo6ZI2aYur+z6KOTKiblyheegz1GaXXrziuCwFaL2/0nqcZWsiygygKq2Vj59JPQqTcB
	WsK1mSqC6XYZIEuoqYLqDX1hu4dYbTzqIS1IDJUM2GEy3HonNZHsktt/fBK/dfTtZ3JVLmJsCBE
	J4LViTUlPp8mrq39blTYxeb2ojhjpfosAAa0Xe79EJS1UWW7Yo9swt4T6FSSgtYwphTbSU0e/9c
	8lERv8yW50Yi9+MIKnTcPrzhkrw4xaNG5ju2qOSlkEc3iyGmjTsK+2++L5t5NQ6N6CAmWI2OicI
	fQX64zqUS44d3YXCZw9oTieomF32pfiHJDX8Z+e4qsj3CJuhXeyMb6T85Wwb4u5m1UaTiu8XFPx
	3D5f/oQeKbSkciu0iNfwhfvXmxoW8apTA4nuwEeJrC5KP/xl4jpu4mgbOcyTDiRjzTKQ5cWZ1/A
	YD4zQvU/iWrV1Jknkk3keGi9eBTV8QfNJx9919toItE2b81MhjCLmjmJ3r/SD7Yoxwix82c4JFv
	jXs9LD/Iw7zM/M5D3YEuASeY37eo62zIH/S3fIy/a+3JZI2LRvb0a2oYgWc9r/pXY11sN07n2eo
	uKjYGKaMmbW2ngSyPnKYvN7xJLz9zwyd1UyE4pRTTpUVO6rBGXN4+GqJ5tRxC28Qcn59SKRnCbV
	Y52SyKKapRdd05N49VuDA8=
X-Received: by 2002:a05:690c:9c02:b0:8b2:bb94:8cb2 with SMTP id 00721157ae682-8b5204ac257mr126095227b3.35.1795980336313;
        Sun, 29 Nov 2026 11:25:36 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b52035bd70sm121784097b3.44.2026.11.29.11.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:35 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:34 -0800
From: Chris Down <chris@chrisdown.name>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 3/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	discards
In-Reply-To: <24cbda94-6ac3-4979-b2b9-2bfa6891901b@acm.org>
References: <cover.1795842371.git.chris@chrisdown.name>
	<8b760dc9733401f8fb5161877a705f4d746e1d32.1795842371.git.chris@chrisdown.name>
	<24cbda94-6ac3-4979-b2b9-2bfa6891901b@acm.org>
Message-ID: <awx8LsVh4NuBpHla@chrisdown.name>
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

Hi Bart,

Bart Van Assche writes:
>That comment isn't correct for removable devices:
>set_media_not_present() sets sdkp->capacity = 0 without holding
>q->limits_lock and without updating get_capacity(sdkp->disk). It is
>called from sd_check_events() and from sd_spinup_disk() (which runs in
>sd_revalidate_disk() before queue_limits_start_update()).

Thanks, I didn't know that. In v3 I'll have it only say why the check
is made under the lock.

>So on a removable disk with capacity > 2^32 blocks, sd_can_use_ws10()
>can see sdkp->capacity == 0 and allow SD_LBP_WS10 / SD_LBP_ZERO while
>get_capacity(sdkp->disk) is still > 2^32.

I can reproduce that with scsi_debug. In v3 sd_can_use_ws10() will check
the gendisk capacity as well, so both modes are refused there.

Thanks,

Chris
