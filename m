Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795980336;
	b=megUfR2NhZlraM3MbKFM27UTZhOmyK5fFUVaLtCyD9MGqGU3Wy7PGhqIPKL2PlYHEgFM
	 pxtbiQWTgmXb/zkbhhXt4bzsT2EFjZyun/OA+2N17c5O8BIdYCY3zSC4+eR/6DYYc8KU/
	 rdaK+xFrXR1lDRcC9zxaE0CpjRqFFxzz5UEVHzMI33dq3A906mivYCbXTzKN/MlDIgh0m
	 rZB7cmvBxgXMwu2tkDO7cTIHOtLPX4i9kvcIs+fqtItolUwv+bKTt1vjWlRLD56pGb3QC
	 o8i16DYsrwHlzhbmX7b+MXe6p6SwWpupB0dZL9KgFezOi0TA4FdiCWrFQdyMAOcjpWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795980336;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=K3Qr1N50Ax4p75coI51Dwnb3VxgdIFUbpUzOuOpSClA=;
	b=U4BIE+7dHF32qJT/xWPutwrPNriToeSWEayRdrMv8Dh2fn1Gsd14TjguUx+v2Uewjh1r
	 qKxfBM1G80/NzNcmB8/DixecB9yuDsvd5lvQWFhJqehqKt/vA66wFCA3XM0vGjOHy2lqs
	 hSsYTpqfVgt7nXZiENOPc3yHwIt3FzEF0EChh+EJ5lOnHFPWM6aEYPW0ZK0b6WsXnlEuY
	 kWKgEtsBWEry3bWuy27YG6PUAp7SQGQR3jNVWEKTjQZtD4+zRdBEODjNB6iurW46eyq1y
	 2YOS9b0eQAVqllnVqPyg+ovRBdNa8pjsMh++6zJU4Bc3UF0lz836JLvT6zZLIqIPBcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ANrE9gxD;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D465606A325
	for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 19:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D465606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ANrE9gxD
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso7397601d50.1
        for <linux-scsi@vger.kernel.org>; Sun, 29 Nov 2026 11:25:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795980335; x=1796585135; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K3Qr1N50Ax4p75coI51Dwnb3VxgdIFUbpUzOuOpSClA=;
        b=ANrE9gxD/uXHHgzDxzTR64JmBwIOUbTRaIN/LbfC4DxaUSKnThf2Rtj1HB7G9Eo9vt
         SphHEL8EiMASfHv6BGL36UrFLmPkSMverG5acF6parYigis8uccyvCEfyKD+S+G7lEz9
         to0HUyoYeYAZYQkmG9rHchSNHJ2xeAaKqMOpg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980335; x=1796585135;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K3Qr1N50Ax4p75coI51Dwnb3VxgdIFUbpUzOuOpSClA=;
        b=EhEZ3xzTi9E8zOEBnO6Nw+URmJfRrOUwdP7zRuBZIQ/HF1zsN4HjoiiQDYtHvawjc+
         YYH02QQmM5uhbhyJdbrvjATgVy+qSVSTLHTiuDFUf5JOIO+mLRvikWtVGYdrAhGHsRgD
         epkSTIz0mi/a17UtvoX9CI+PgP59dr+L1yeyepnB6TorrzGB/BXWcFYFBC/vn8LchkVv
         MbYSc1pPcsCSJ6z4zljo0eTTAy5NqsIpVrrk2hYGQVW35+CSSIp/oN3IWkJlcCe67A26
         nAN+6/62GfHneUORTrvzbqTuAt0EDAvw46Pb7XHQSPs6dJtUEFKcsBLiRfDGmb8bwlMb
         cq3Q==
X-Forwarded-Encrypted: i=1; AL+hErH/BM1vFacMDZgQBwQ03Y8uX6WsAkImRJAAUv7nNSFUG85TqrfVytX6X08nQSqfL++cRswP21psJ1jD@vger.kernel.org
X-Gm-Message-State: APuU4Z8HmCZWsdI3Lpi1c2KzQ3Rfkwah3tl13IYuHb8mjrnoWFCDxT9o
	WM5EuZqDw1vNQ7us9zNL6j7J3ZDTzWyE2X+gki9rAgPC5nzeSQ6z4O5fuSRSJfg36/blAD6+LaP
	6f+J3ijbQpqC2n5vkdQ==
X-Gm-Gg: AZFdTZe8uMhaP+0EPKl6tyAW0h4vMWi8Kjw623oTX+ekGPcZplJ5SvMlj5zyWckYhi7
	Jo9rrDIiEmnwVRI76qmRzybDL5GF8Z8VsDn5APG/5t0Awe3t0lWnKfj6ZTOulZ2xZdaEwKEdObA
	JGlu88SfvqrU+kPrBwKnGC+oTvRQLstH/hGqQVYPiSpLSlaZHS6PAF2Vt1ipgMNCwz5IfyEJDbV
	TfHhUIp0f9gKmD8CSzSjy3/i1u3HGgD6xrqeExuXWVnBpgooLgEL0HrWTQN8OQxpeEKn8ZenKc3
	8MDuUhN9l/NYMb8S/37pGIzRlrCX/lSyRt4RBM7ZdrUMSGn+uupZfggujsQ3IdWwHezhmMxad6U
	+1y8HIEKWZIVh0/hv2HElE2Umb/hap/RvEQ+Q83hMdqanwGiV0XB9JMzgpzzd3kDjUunCwmTeRp
	d6iVEzbqp0SnRwmGw99WGLhyA1xSyaWz+VeaZw+V6vjhKXE+SJKRydYBj3CMvv8ElnnqzY5RLug
	xOPeQpdy0q+JU/MimOQ48txRENGLU1AxBrwSQ9Utk5EQAB1JlRd6ntfhGxIu9N6FlsqGUkiK+4X
	chvJMCluw+wvPUF7WYrRYj+jlMddSTyjLVp4YQY5U5oKENaAwkznQJHP87oOaQeSGWKWlRjFo43
	BgT9DIn9R94k+SIeYYp/TzR0qokHrscPiQLE3x213V2wbo3zkV7EuJ3qr2sF6yeh/aEv2dlUo/D
	U6OSN8NbBddA8P1le6IjYCSMgDmNoC583fMi0udhhfdyTtN14gWGwdsN8LtByC1D+Uia0exW+vc
	+efJvT2jA7bzvPCAZr3qUXH
X-Received: by 2002:a05:690e:b8d:b0:679:cc49:55cb with SMTP id 956f58d0204a3-67df44b8ae6mr15104364d50.99.1795980335207;
        Sun, 29 Nov 2026 11:25:35 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5201ba5c1sm120945437b3.3.2026.11.29.11.25.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:25:33 -0800 (PST)
Date: Sun, 29 Nov 2026 11:25:32 -0800
From: Chris Down <chris@chrisdown.name>
To: Bart Van Assche <bvanassche@acm.org>
Cc: "Martin K. Petersen" <mkp@kernel.org>,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Christoph Hellwig <hch@lst.de>, linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v2 2/5] scsi: sd: Fix data corruption in WRITE SAME(10)
	write zeroes
In-Reply-To: <79cccf57-7539-41c5-a4d0-dd71336f1111@acm.org>
References: <cover.1795842371.git.chris@chrisdown.name>
	<d7cba111662e11f810404d5f39cc72b4a357f442.1795842371.git.chris@chrisdown.name>
	<79cccf57-7539-41c5-a4d0-dd71336f1111@acm.org>
Message-ID: <awx8LFEevHSXbM8m@chrisdown.name>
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

Thanks for the detailed review! Much appreciated.

Bart Van Assche writes:
>(sector_t)U32_MAX + 1 is easier to read than `1 + (sector_t)0xffffffff`.

Sure, I'll use that in v3.

>If zeroing_mode_store() uses queue_limits_start_update() +
>blk_mq_freeze_queue() + queue_limits_commit_update() + unfreeze (like
>provisioning_mode_store()) and updates lim.max_hw_wzeroes_unmap_sectors,
>it closes these races and fixes the stale unmap limit after sysfs
>writes.

Yeah, that makes sense, I'll do that in v3. The limit update fits in
patch 1, and the check here moves under the limits lock.

max_write_same_blocks_store() needs the same for your second case,
since it sets max_ws_blocks before it takes the lock. With scsi_debug
I can get v2 to send WRITE SAME(10) with a count of zero that way, so
I'll change it together with the other stores in patch 4.

Chris
