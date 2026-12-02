Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223758;
	b=109qq1Qoffgv3XbTimz5tc2X6VGcVSlgmTQ0c42TuqRbuonLekjR9ABOgIkin6s55XaC
	 mFsCc4nb4h4cOCS4YfSh79kFvn88ROxcCIWJEB7UA2/fKB9nE4Na1XyGe5x1//28qF6on
	 5i9OSEQBHgkA6ub7xcOQl90064ULDhsBWSxDlCu+RuARkEBzUlqIRwF5xiUZgdVUeNVYF
	 g1zAjSmB0fNbq0VIkvZSIgnGtUCMuZG2/eAPWRNPKr1sNG975KBfYXxipXl8VT+qvW0sz
	 k7SjKmDyiP8QoNP3rElTf88rn+UJSUttz/Kze1NgYYX7ll89MAF6/jFMQtAcKrReEJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qDZNhQqTLiJF1VwiSCbsu2KRCKCLE0ZjS6V1S4mZcHQ=;
	b=x4ty++svkIjBjEYF+m9brcMyyFhOKNdvOAqAb++lK2RO+XOgDijEHk6rHMGL95tGk4N8
	 E+wH+SCZUAq/JwqCYTd1MIvZuJgrA2y752XOTKOI2tbRkEuoeHMm32NkAeGm3SEzbCE8q
	 Nz5hQZ83AigiP9Yw6jVsqF/jwrjMbq84rOzbYShw8EWXHzi2bVg9k2XRpisYBZUeag379
	 FgVGbtnHW5lVdPdaIpXk+VVDIpIkG6ohZNPKIiaosj5IkLbxSf8uCCRYcno+BUtyw7PC+
	 MI3wbD1fCMLhUPnJOm8yE69pN76m1cYRYSX8yFCgXPh4GeVVHZbPjOZQg3f3/JYCLlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Zsp2fb6B;
	arc=none smtp.remote-ip=199.89.1.14
Received: from 011.lax.mailroute.net (011.lax.mailroute.net [199.89.1.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD91606A32A;
	Wed,  2 Dec 2026 15:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AD91606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=Zsp2fb6B
Received: from localhost (localhost [127.0.0.1])
	by 011.lax.mailroute.net (Postfix) with ESMTP id 4jfgwY5PZVz1XMYJf;
	Wed,  2 Dec 2026 15:02:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796223755; x=1798815756; bh=qDZNhQqTLiJF1VwiSCbsu2KR
	CKCLE0ZjS6V1S4mZcHQ=; b=Zsp2fb6BAaXwHTw1ttNVrJxysPrGGOV7BnApYJlq
	QBTPDCDvxIxrehBjeDHh6H/nUe921LHXDHLP0k2FJ+6obKwfOmG2chHqZF5dSBTF
	02+wkn7mYgpU6VVWBWnqCd6VptfjtAbnjO4PfeEd+JKCbD2E7Blnns5PWxUZf08o
	rcReHD+0O3EJvan1Ywe3xgRbCQPoSsQXF6tuQigQdhI+hoUuSWRdsgEf5PJUj9Hc
	Vhb9bEx2CTVbU0LtGgCsdsb1mgAF6Q6aelZlaZLgHc1UjV8ksqXRKfmGtuvosx7T
	Fn4Rkz5YkEfpelN0e+RyUyyySTiMUiiM9qwhaGtW2doWmQ==
X-Virus-Scanned: by MailRoute
Received: from 011.lax.mailroute.net ([127.0.0.1])
 by localhost (011.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id WLYECsZUtrQa; Wed,  2 Dec 2026 15:02:35 +0000 (UTC)
Received: from [192.168.0.215] (c-24-6-239-25.hsd1.ca.comcast.net [24.6.239.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 011.lax.mailroute.net (Postfix) with ESMTPSA id 4jfgwV5nzhz1XMYJg;
	Wed,  2 Dec 2026 15:02:34 +0000 (UTC)
Message-ID: <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
Date: Wed, 2 Dec 2026 07:02:33 -0800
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
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Thanh Nguyen <thanhnguyentuan2007@gmail.com>, Jens Axboe
 <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>
Cc: Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/1/26 8:15 PM, Thanh Nguyen wrote:
> diff --git a/include/linux/sbitmap.h b/include/linux/sbitmap.h
> index cc7ad189c..620480e33 100644
> --- a/include/linux/sbitmap.h
> +++ b/include/linux/sbitmap.h
> @@ -185,6 +185,7 @@ static inline unsigned int __map_depth(const struct sbitmap *sb, int index)
>   static inline void sbitmap_free(struct sbitmap *sb)
>   {
>   	free_percpu(sb->alloc_hint);
> +	sb->alloc_hint = NULL;
>   	kvfree(sb->map);
>   	sb->map = NULL;
>   }
> diff --git a/lib/sbitmap.c b/lib/sbitmap.c
> index 4d188d05d..59879e27d 100644
> --- a/lib/sbitmap.c
> +++ b/lib/sbitmap.c
> @@ -119,6 +119,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
>   
>   	if (depth == 0) {
>   		sb->map = NULL;
> +		sb->alloc_hint = NULL;
>   		return 0;
>   	}
>   
> @@ -132,6 +133,7 @@ int sbitmap_init_node(struct sbitmap *sb, unsigned int depth, int shift,
>   	sb->map = kvzalloc_node(sb->map_nr * sizeof(*sb->map), flags, node);
>   	if (!sb->map) {
>   		free_percpu(sb->alloc_hint);
> +		sb->alloc_hint = NULL;
>   		return -ENOMEM;
>   	}
>   

This patch looks more complete to me:
https://lore.kernel.org/linux-block/d8da37180d44f60c0d4345683bfa2e3a2cfb8335.1795999192.git.bvanassche@acm.org/

Thanks,

Bart.
