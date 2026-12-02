Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=199.89.1.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230745;
	b=mIQFSF7T0NJmb3xDazszEqJq1LarOb4GwRZkyiURi1Pe+NU2yJGAPwcsudydm1xopN/X
	 VdujO6v68Fb4DoCiAiJtJ+OjlM9qIzCtnJWk5pJiI8f0xH6kN1EhgydfCalxQ3lMBNK0P
	 oFkJ57tufmc8Txex1KGy8nmSw5MGuroQ2wjb5H01T3sBrz6xh/NrMmU6ARclOKpLksM5q
	 U1b3Qm1j2rUUt7QxMh09V1OODg6hn9g6YugGbP5aRlWu5JQa08hIpfrT+J2a7MrFOT3j2
	 hLM3lx/mmoTdX1kWcwRv5TC2rz8iN9+M1kJ8mw47L+CRWMItYhHQck+TqUOnOFb86RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Virus-Scanned:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=q1+gcYIN0S1Vev9X0jfPMLREghTTTKx5+cxkSCsGzrA=;
	b=P0BmhSVb59Y1GceADrdPN9I+eFPyO6wM1FqhB1Ot2K0d4ZJPvW1hnUQUGcPS/zIjALfJ
	 /CIUPR+4LFTYRGjZ4RyDRDe8kIWZ7kO7pomgNlZfSqthz1f8NYTDw6DRInCfnnGkPbHT0
	 WD+/uIzPW2oPmT1UJjamY4FpsLVH2R+uQ1AVNiLhAtTDnLSjeXNPHqc0Y8UZcvqq3HN9v
	 gJ4D97bp8/lLVAy8hjfxc5mnRY3Iwz77f3Xsh6YCGDKdOMKGvwglkDTLjr+x320EQyjEx
	 Fo7k8OKhxXg1SGDbasfsjd71ZgTUSaUAzTmNYYIQ5k0XVAIvAxKswRROTxJNctfZLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=acm.org;
	spf=pass smtp.mailfrom=acm.org;
	dkim=pass header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CG0u4y2t;
	arc=none smtp.remote-ip=199.89.1.16
Received: from 013.lax.mailroute.net (013.lax.mailroute.net [199.89.1.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F9A606A327;
	Wed,  2 Dec 2026 16:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63F9A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=acm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=acm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=acm.org header.i=@acm.org header.a=rsa-sha256 header.s=mr01 header.b=CG0u4y2t
Received: from localhost (localhost [127.0.0.1])
	by 013.lax.mailroute.net (Postfix) with ESMTP id 4jfkVw6DVGzlfvpw;
	Wed,  2 Dec 2026 16:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=acm.org; h=
	content-transfer-encoding:content-type:content-type:in-reply-to
	:from:from:content-language:references:subject:subject
	:user-agent:mime-version:date:date:message-id:received:received;
	 s=mr01; t=1796230743; x=1798822744; bh=q1+gcYIN0S1Vev9X0jfPMLRE
	ghTTTKx5+cxkSCsGzrA=; b=CG0u4y2trQXG2eMzw5fuuj4xHXtOa6jw7fa504WT
	X3wm4sbcwil3u8EXs4HqGaIcjDtAFiwr99HoNmb8q0zlkC4pxCUBZieiRgURyzq/
	Vw0RzQ1abe6ntZ1Uj22SHqczP3gkI98c7Zpg0Mc6m1K18gsgdkO9CtO2lLD20MnH
	8y5b331plazYzg+N868ShHClQG7Utmyo14tw0zr05IbeRCZ4SD4I9E3nPkjElOuB
	fFfuC9yel/yzRAqbEYn6UbzUYKAlY0P2cF7/KqxyYvwmswor2ykErkK/ivoZJOlU
	1vn12cw+0vkd+a/2UIRrGhfNV1IvRw8pQT3eQU9E5M93Qw==
X-Virus-Scanned: by MailRoute
Received: from 013.lax.mailroute.net ([127.0.0.1])
 by localhost (013.lax [127.0.0.1]) (mroute_mailscanner, port 10029) with LMTP
 id 69wk-zjNpcQR; Wed,  2 Dec 2026 16:59:03 +0000 (UTC)
Received: from [IPV6:2a00:79e0:2ed2:d:2bbf:c70c:d5cd:e54f] (unknown [104.135.182.43])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bvanassche@acm.org)
	by 013.lax.mailroute.net (Postfix) with ESMTPSA id 4jfkVt63CSzlfvpq;
	Wed,  2 Dec 2026 16:59:02 +0000 (UTC)
Message-ID: <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
Date: Wed, 2 Dec 2026 08:59:00 -0800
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
To: thanhnguyentuan2007@gmail.com
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
 Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org,
 linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
 <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org>
 <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Content-Language: en-US
From: Bart Van Assche <bvanassche@acm.org>
In-Reply-To: <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable

On 12/2/26 7:18 AM, thanhnguyentuan2007@gmail.com wrote:
> Thanks for pointing this out. Your patch is indeed more complete =E2=80=
=94 I
> missed the dangling sbq->ws in sbitmap_queue_free() and the
> init_alloc_hint() failure path. I hadn't seen your patch before
> sending mine.
Does this count as a Reviewed-by?

Thanks,

Bart.
