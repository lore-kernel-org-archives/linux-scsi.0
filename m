Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944135;
	b=LgeZiAt+hkaW8icgJCvnfDKDAP385Xf++h61tPZTtrWEunl96A25SAVWfKWv1Ie+ATvd
	 I+Y2CFdqW+QJRnETJblpnCXEWXlgz6gZl+wVoyEM4kRRZjUMQxoSW93yQBokoEMB0VD7G
	 7OQ/7W9e4xVc0k9Tmri9hpz/+lkCSwlkyXM4sM2xllY0emjPIll1Fa39KM+agzKeXox43
	 Q9EpcQ2AD0VpGjC8Egi9thhtZJkJ+PRCubZ6uRSAUXTSnah4q1ucQ36afU839iH2lSzK6
	 wh9fM7/KJRTU+B4adFekEt3ExLamayHn3peoldm+Q6efU9IfTNiScVp3ccsNqzfL+NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944135;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YJNsbO/lg50WNDIIewR4SWCVCGMGCf7hU2LWJrVY9YI=;
	b=wLxSCu/PMg+7Nw1kGzid5hOyCYIyg8FotpFg6s+U9Lxl9vbAKs2Udii16GA5HchbrUn1
	 3dAmQzHeMdITXvtcGEo3YQev5OFXLRGc8nGdhQh5rj8xQ/TMCtcY4Wl3N8Kmwve6kHGaC
	 uN6N8DRW6I0bjUrJKvndEQCJJJ88gm9yyCfDTCstCDprdWGa1bVikPKFP2NmIwAvxvTYh
	 n+o9SbpZSBlBYzbHMowBgsDKKMekmKNgATtIUlPYsa6khMdHj2FX1PPR1Vl3IL6KNd9n9
	 37OBMiOfIq02726D7F0qwvCHNiSQ3dUzmLxDJ+aiTBrw/hjQT/yPBK0AQs0z+wJdS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MLIJ05kH;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA994606A325;
	Thu, 10 Dec 2026 23:08:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA994606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=MLIJ05kH
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jlpKr4Sqczlfl5W;
	Thu, 10 Dec 2026 23:08:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796944126; x=1799536127; bh=YJNsbO/lg50WNDIIewR4SWCV
	CGMGCf7hU2LWJrVY9YI=; b=MLIJ05kH5AD/nVrDMbp6HfQ0Ihhva+AUed9D+q70
	5wMWhSrSRU0Y4s2ouz5Stnzt5knd+g1C4YzcHYwblTjRUA2jG8M7S6rI8OqJ9zUT
	6So/REry8wEncTK32fqD9IymjFmOHa5Pfh/kCOtG5rPOW6upTk6fcUDYFh+5dIe8
	BnQEU567PAognQXo3KZBoSZO+uKCL2YQ4QBoERVqS5MA7QbAK+Xki4wNpqQRSzLx
	4wXhGPUPSpQYz668mm16t3qDCwC5HwHIx8zbQbeG5cUFA/AyHxKL6D1/I27+YMde
	mWV8aWBvxcRyEFp7ztqEQ1hmnTQMe+P/QCq6F+HDcrcP1g==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id u3a27D1cEjem; Thu, 10 Dec 2026 23:08:46 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:6ae6:8fcf:9bef:b26c] (unknown [104.135.182.40])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jlpKn6qhRzlfh97;
	Thu, 10 Dec 2026 23:08:45 +0000 (UTC)
Message-ID: <8e9e0f22-3069-411e-98f8-5af896582f76@acm.org>
Date: Thu, 10 Dec 2026 15:08:45 -0800
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] lib/sbitmap: test that free() clears alloc_hint and ws
To: Wang Yibo <wangyibo@kylinos.cn>, Jens Axboe <axboe@kernel.dk>
Cc: Andrew Morton <akpm@linux-foundation.org>, Ming Lei
 <ming.lei@redhat.com>, David Gow <david@davidgow.net>,
 Keith Teeple <keithrteeple@gmail.com>,
 thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>,
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261207010704.283431-1-wangyibo@kylinos.cn>
 <20261210090501.241825-1-wangyibo@kylinos.cn>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261210090501.241825-1-wangyibo@kylinos.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/10/26 1:05 AM, Wang Yibo wrote:
 > v4:
 > - Describe the SCSI error path accurately: it frees once and relies on
 >   sbitmap_init_node() clearing alloc_hint on its failure path.

The SCSI error-cleanup path description was removed from
the commit message and code comments rather than reworded. This is
fine since the new tests do not exercise the kvzalloc_node() failure 
path in sbitmap_init_node().

 > +/*
 > + * A zero depth takes an early return in sbitmap_init_node(). 
Poison the
 > + * struct first so that leftover pointers are caught: both map and
 > + * alloc_hint must be cleared before the return makes a later free safe.
 > + */

"before the return makes a later free safe" is a bit awkward;
consider "...before the return so that a later free is safe."

Since the code looks good to me:

Reviewed-by: Bart Van Assche <bvanassche@acm.org>
