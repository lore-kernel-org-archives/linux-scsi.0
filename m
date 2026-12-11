Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023793;
	b=088ntJzEsX0XgPXwaiddYkLuLFc88KA5yvTPkz6/Tb9T9xLoUZuhZVnpi3WseuT3lmcV
	 D6H2RndPVWU7kXAED1ii/FB1FDQueYwdyRncRJIXmk4lwH1zMhpL0qkTP1iis7OUdj6eh
	 ObsMuI0bXXkF5nQ/MZYHI200uAYkgD8fDkBOEIdLh+b3zO7LJsH/rvelbZNiS5sJfgxWc
	 lDge4UmNyIWaYCH8YNgrg4AmvhccE5vYpDLnPy4CcORNVR/LhOUNm+Za9OOHNbsH/8+Qp
	 +syozxkrb1urxuthkdxLPCBAgY0rIKgU87/oZgX3g2mUchjxpgcQ7AUsAAEXcr4dzbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
	b=DI/behTXTSwWQDdggM+Nu9oE24c/mUCRXAMGh7SKxrbwG4y32NEINqEA8s/Pk5mukahn
	 HnOZkXUPKmzXQKymF3veBu0Z9rQhEty5gqlOyVcLovntzCNziHjrD6/xw7UdjrlBPIXVD
	 BVvpCxi8AQLDM+Rsg76fWczMcV7sC/A0N6VfhP2K9+AkgiZneR6sX+KcEutdUO6TrF4u0
	 8v+jDDeXNInfQP+vTVoRCocwJzPHjJTC48bicRlxxBpK6HviO78W6zPyNluzyIEJOqjI8
	 U0PLybyyBK8Wq0RaN+7wWZ2ebgMAO17FaReLhwCI1aTTmG4Se14wpjX8BccaARY+mEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1797606A327
	for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 21:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1797606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=vueVs2ss
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so2808337c88.1
        for <linux-scsi@vger.kernel.org>; Fri, 11 Dec 2026 13:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797023792; x=1797628592; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=vueVs2ssiX+c274UscFsGRZJkmitqIg7x32NdH8jkpMib+3pLy/isvGA55/RlXzhcC
         KnOn2kxGooMg/mKtg4JF/VN/egqY57461Ri65jXs/4qLyKsNMFV+xWb8/dhp8nFDU4LZ
         v557K4bs2mdiXEewmhhqA4GamQte0dqq5OO/4CkTjR3RJ7Lhey1Uy7NBbiJC5IzpMdiF
         xKEUGRACS2CaBnjW3pV6+OKBbj4VzrbOx4DBq8FMmJUsvbGuuBZdajsKnNdYBqV4ACZF
         RY3oqUOevqYZ8clOg2XCT1ZS96Insiozqk+f5uNqWSyDoQ26moXk1n5HDE+xl7OMyNRn
         e4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023792; x=1797628592;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y8j2xAqtPj7f5VJAvlQMF46rs8RgwTBnle+pTTPyYT4=;
        b=t7is77ryFyYyZCJbx93r3MvPsz2FdfTg3KzIf13yRM6F15yzfYL9p8awJMhw3Pw6s/
         a4Y/YglO/kN8O7okSuokrO2JQQWXDY7gL6nkGH4FCOr5BEoDSO/6CimfeYmjKUsomyyU
         SidJG766ENu2T3ME1VU9QkX34B5inRSLiegceM84NPxvdisUd8ql1ktsXIQwbgZ7JiBP
         wMqikjQ3b4vNYDc52k5MGk6W7TXT0gaaAe/9HvLsLK9pOz0p5SxMOAetGdp9qB/oy6Pa
         ZsbgOApkMjbFl1AaVPQpb5x8clOj3d+a2p0CZWPARqvOK85QVwVJh3MMgLWdJjOQYT6Z
         W3Yw==
X-Forwarded-Encrypted: i=1; AL+hErHBpG700EKkA8GrVDOrxZK+FFbn6uGcwUD8zBcFpjn6t201idpnzTW4IHNXR8ybB9mgfGc+2TL07nZd@vger.kernel.org
X-Gm-Message-State: APuU4Z/0ZGVSQYCo0V2wktgEhsqCRvGk6KMURareF1BO4gEr6B0ACFZA
	fU+sVj6P5xbocPmGHaTzdfEHDUeSHcmTL1qDHiSoRpd/Ao/y4nyi+90YZNAEdGH8Ad0=
X-Gm-Gg: AZFdTZdKyEsb7/hRLgQVI8bHAUZ4VyRauIznvG4KoTMTa0BMz1D/axS0naDxO5SIeBl
	XuN8UGrWpEwNQCRCSapaz4BmuTR4/IvkIZpYzdzzima+f9+4n/9nDpHgO6Hes12QRTkJ8STG9rS
	VJ4Xv6feOj16Yt2AA3QIUhoqJmBF994qsfD70eT5NXKXLpATYRYkYDAGNhes9xCVRTdFTXZiTA1
	YUmGGS63UF1JSIaL9pS+TTZPmeyr9GuHExNBs5dnnMIAxBubnizdCzIgP4np6l/RQ05hKFKXWBi
	vqKad6LEQFKc8RG7JYLSs1kaptDsm1ahSKDKmeWDJKdVUcd3chxj9p+n1T9ubWUU4aS5O3aiWaE
	nUbya9XKgIR3mmQCOm2+EZOo1YYkL3x7ggyjcv31+jWE+89ZK0Xhp8ghjIPD5+RcmDSdHhXfGee
	GHZSSQDdfKEthpHAXoSYTfprC/7zuO81YcVYMFOAvsC+lt//dyzPpIRqHuTbkgOSKBaxclOYHX4
	f2+tEln0woeYTTnX1ucLpLg1J8YZY1gnz9bBB9jEjYpbkquonDIku5Z8mg29DPfvCRfS5PjKDBv
	BiwaQ89K8KJJwCX1NRPREo63UdR1pokSKmRgA1sE2YJBrZyVjJ9t3zDjvG9RRjEWfbWdy+TSRFc
	SuW+KtBgzekBp4ItHxYnRlCIWm79GmsCxusIrBb7xJhFMANaK
X-Received: by 2002:a05:7022:1716:b0:1b5:e38d:302b with SMTP id a92af1059eb24-1b614de7e0amr2650954c88.27.1797023791913;
        Fri, 11 Dec 2026 13:16:31 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6204e5279sm874808c88.10.2026.12.11.13.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:16:29 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Wang Yibo <wangyibo@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
 Bart Van Assche <bvanassche@acm.org>, Ming Lei <ming.lei@redhat.com>, 
 David Gow <david@davidgow.net>, Keith Teeple <keithrteeple@gmail.com>, 
 thanhnguyentuan2007 <thanhnguyentuan2007@gmail.com>, 
 linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210090501.241825-1-wangyibo@kylinos.cn>
References: <20261210090501.241825-1-wangyibo@kylinos.cn>
Subject: Re: (subset) [PATCH v4] lib/sbitmap: test that free() clears
 alloc_hint and ws
Message-Id: <179702378898.371922.8051517939740029856.b4-ty@b4>
Date: Fri, 11 Dec 2026 14:16:28 -0700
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
X-Mailer: b4 0.15.2


On Thu, 10 Dec 2026 17:05:01 +0800, Wang Yibo wrote:
> sbitmap_free() and sbitmap_queue_free() clear the pointers they free,
> making repeated teardown safe.  Andrew Morton asked for the sbitmap
> KUnit suite to be updated to cover this.
> 
> Extend the suite to check that sbitmap_free() clears alloc_hint and that
> sbitmap_queue_free() clears ws, including a second free of each object.
> Also check the embedded sbitmap that sbitmap_free() is called on from
> sbitmap_queue_free(), and add a zero-depth case that poisons the struct
> before initialization to verify map and alloc_hint are cleared.
> 
> [...]

Applied, thanks!

[1/1] lib/sbitmap: test that free() clears alloc_hint and ws
      commit: c46f7ecbbd38d8d4b908b9764c8957619ba2efc6

Best regards,
-- 
Jens Axboe



