Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798229951;
	b=lbb37W7lCWi5Akjyq7mRwwRlKVkfn/7RwO/lo+WwV8xI12448kc77CicETHRhsOnsMya
	 VARhtGyX3V2irzuIJV/LtsQCIElu2mqGsT9aJVowebj5QPH6PFQnLTH2cARxtx9xuMyTt
	 oy9oneP8fPsc21odLGEuGLfEQNn8lnc4uNlV4bvaWgX2dh/mkfUPd8O1AwWWi/KeBTWE5
	 JvYJ9nAlIq8fDeDX7EscX410BLaC5K8OYuHdeCLycw3sHtoznRygpw2j+5cUkQtMpq6Vz
	 vmV1LQpVcBFkcK9PbJwgnLO83TCmg2xlL3329+utGuGMpUHMqCxZrVwx26B6HbpQlUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798229951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
	b=14F2frvLw48SQK3SvmHn52Q4za5CzgEwlYdsADUeE0Dma63gFsquGNDw2xFxuMWaSE7a
	 zNXLtxIheDHTZJBldZ0ZBdx4YsW60rRlWekTCi/odIx8w7nPwreWV74vtrcHja0caeYXN
	 VULH8O2QiYWr7Z5yDJnnKeZEjEFrxbG48G40wLLUa+rNwY2GoeEmkgFAbAuRp/hM1k0EY
	 DcH0HGtaVtiFUaKvQvwuVosJA1VSy00umcwCHxkcdGz6NeXIjKb8fVowv6Xp4xkPAR+44
	 IuV6SXjDgr/AdbsY0YKhkSdyC/UPRw4IZd631jQRhGJ4d8CSFdN5HzoDbfrFR28sGrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03C05606A31A
	for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 20:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03C05606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=tx9+UZ1Y
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab327ff1bso2411614eec.0
        for <linux-scsi@vger.kernel.org>; Fri, 25 Dec 2026 12:19:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798229949; x=1798834749; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=tx9+UZ1Y44L+5H682gn5sbPI7f87nkxECGJhNRN5pFplzNbAs//AxP+0jAAJ4mdeDB
         cBshuwSWWhqiQqFD2XeikuqfzhfKRgQgYC9eGDhyOnKuU+3K1OT2XMtZwjToQdlR4jfF
         kPv934h24CQPcIu/h1nizR8rzPzd0irRRb/DtXLlqc9w+txsIUJDzaI3Y6Ky4FVMy0UH
         0C2Ah0TSjBPfx7r6ecGM6vLLZpNTUpRzXuY7jFHL6igfZPf2vajN7fa/OMJDO2kI2TUk
         mUnn3DjDbvv2sAesc/okVDKjVgf0fqnZkb2pl7RWyyEAG6MCPMTzkFaPZVaTF9a9FrjL
         3/iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229949; x=1798834749;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sEwOb5sI7To7DWPXKJu4V57QqUPA2IQ9bFowQilyZfw=;
        b=vYHTJCdJV8lwtJ2BvwA9vTmvkapOrgcxTqFSeuL96NELBE8sXb9y6H+/z37aePJvYR
         hTmbnfUkcBVfdHHihPrGjG0QHIAwwIaLXFHqnxKZLMDm6pJ1b+YVS3QSdKp4l79tx2a4
         CGRVjqjGm/X7vxocjh9zbKCreqy8khpsY6Qiz9um1AiCCRj7OIxg5oR0tFX3aAgw3I2+
         KMdeWZ17a8Yh5zrhd9+BClDlbMoDvRRUO0vC14gxRt0hM+4+g+GCmyRDPRN7BcmJX9LH
         uTWH+Hpzl8isY2A9XfWlgn6HT5rkNdhZzoTRaSiKN0Bz0xfGXYPczgE6EK8nPQEzuhsg
         mUGg==
X-Forwarded-Encrypted: i=1; AL+hErEd6aTu7biP3+nsErgV2YnQQS+wVuJ4+Nm2L88TKuUi/ZHth1pvbD4Fyj58dYfmKlAzOaJCbKk+nbV8@vger.kernel.org
X-Gm-Message-State: AB4q+uEhj6L2ZaL1fJAhMqmWyualfDcXiS4y2oXTTkxoU1Iq1i0GUndr
	1ZLeOLVaA5wqPEN4Ui5NwX4GqCZ+uVXGdpqBv/gV1tm+TohCxRZvzscMeOwPmxK4Ff8=
X-Gm-Gg: AZFdTZc7C7AFkt8GK2gRmEWfjsUYHB9xhQEzsidZqbpIzrGxejDDdFtuHbIUrKsiFPA
	sE13XQUru2948ygzHKm3fcCtoo2pLfhecuul3TeuoakH+iasrvYJEL0144ZBGpY37QP07baWwc7
	7LLJ8mgbmHBSbtjwj0fboq4ocIH/wT4SzxwJBhCcwA+22+d80SDxdY0w8xSUpn3VhC3jTKLxCtv
	C3/Rcq7yX362hG4MjohIpo52CNjTb6JcEdu+6F8boKvutF2xV8488UyepHr0vFsR8MR8G+pxSMP
	ggzDv0XoNIz/2KI22gFFQHWE3IAXf16AgbjA7sJoN5XALA2rU7F/36IV4StaecGPmf9irAnzJnC
	Vi5yYyTBxGoeuXBTN7CUP1iTLEcOfpZgdGjs2M5zL6lBWnx5V8lhTPdevxGa0ZXUV5sPRLaCGHT
	hliUv4oZTfTn4JiudvCEuvB+HqaYKauzMEW7egFejT4CEWx1BTwquz03cImF+NR0LkmuGLvmEeT
	tmpJaQhzW8HujfipJdm72FXZSz2Onil8OTlhnHxuPvqmg4AdLcgIU2IJCTCmUvRAUq2kdxfnTbl
	ykkNF4BBvWZXkAhWkgrKK/Miui8m1MQmrtPTyvqVeVOoXlOpF8b0dXozjxYStAeP8w/IulQsOmM
	SUJCmZNCyOxw2mBJZSbhO0nNf91U4vr4STnZEVcJi4UEc4ZyqmlOE7sZdQ+uUwPsB5Z75iQ2lHO
	fKssJm0xxQEVfU2NWVLA==
X-Received: by 2002:a05:693c:a8c2:20b0:38a:9d80:b4c4 with SMTP id 5a478bee46e88-38ad34a9506mr13595402eec.0.1798229949157;
        Fri, 25 Dec 2026 12:19:09 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm12166616eec.14.2026.12.25.12.19.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 25 Dec 2026 12:19:08 -0800 (PST)
Message-ID: <04c2b2f2-5120-4b92-8b7d-e63b3184009e@kernel.dk>
Date: Fri, 25 Dec 2026 13:19:07 -0700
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
Subject: Re: [PATCH v2] sbitmap: Fix out-of-bounds access when racing with
 sbitmap_resize()
To: "JongHyuk Kim(MalHyuk)" <malhyuk97@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <tom.leiming@gmail.com>, Bart Van Assche <bvanassche@acm.org>,
 "James E . J . Bottomley" <James.Bottomley@HansenPartnership.com>,
 "Martin K . Petersen" <mkp@kernel.org>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261225201639.1058200-1-malhyuk97@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

I keep telling people this, DO NOT respin and repost so soon. Let it
simmer for a day in case other people have commits, don't knee jerk
react to a review and repost.

-- 
Jens Axboe
