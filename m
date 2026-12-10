Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878160;
	b=LquKgGWxHKJBWSCj+nS9zFiEJZ9AbjBAmYSll9tN3Z9bQE59yFj2cteOvsfF+ML8fB2d
	 1jh0HjPIaWHbzKjtc9Kou0HfwVTd+IntCkfMzuwMQ4vAI/7gaeU80Ly6TOSeO/LyBexc4
	 I07blHcBvsqc28iiffA2ca8i3Ok2XYG5P+8NjbZI7Z+QWjTH88EM5dI68yUW7XMF1bH1a
	 0QWaD91kYyg5IxG57j8LNjP9nSjzLfzAAtDapjOXSoLBq5azRrMr2pyltHljK3miauDKg
	 DqNew+qOpuNxrjODj+ar1fudu9jdaZzbG2hMYIdeTzK6bg3WQ4Q4U5x3Vxw5/AnqPEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878160;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=q/4JlK0/kCaTOFYD8GAig1IMaeBGc/lkDO4Yc7LVbWM=;
	b=O38YPMCWwK1G+hV8Psde9gfyKG8MBUIMkgZOYbq4vvJmBa9vvJVrAST8LPxTi8WwqzUT
	 WzXe5HS9fIyAGMaoPZlwZkJQF+hvhw6Ncn1gH2Nbwc2ZGZh1USnIDSEsuw06Es4gxzj3l
	 D10P3huGjBg22bVcpJddJBkU9UZ0zysW1iBrsf+J7ryNPgSIocTfb45JUh3McLGUfTO9p
	 LBTrxV53LlMqQlc17gO+4l6r8lR1RjdQvp277GkfOSHvw5hKatB6MTMNxemxu9Oj3ww1Q
	 EROmWbLfqz7j4XAf0M87PCqxW8EMSSPQ0DuEH8+fs3kaOwMjFJ9I3xpANbLUDG7TBvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DZ+8wB9e;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A43C0606A31D
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 04:49:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A43C0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DZ+8wB9e
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796878159;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=q/4JlK0/kCaTOFYD8GAig1IMaeBGc/lkDO4Yc7LVbWM=;
	b=DZ+8wB9e5xEKUgAwi+2j/aYGrAIpRx3mWNdFioGwMCJa9LHumnxK5BwVHhlKrjN+imwjU/
	iUBlXscX9by0g47IWdUN/PUDaUkjNIN0Jj85wJ6MAuH/3CarXRURQrXhL0pFvM+hemIMPu
	ASmZxhcNpodeTNNRi+4mtCvv7KKYtyQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-439-LA72a5AmNJaLtTyK_hlANw-1; Thu,
 10 Dec 2026 04:49:11 +0000
X-MC-Unique: LA72a5AmNJaLtTyK_hlANw-1
X-Mimecast-MFC-AGG-ID: LA72a5AmNJaLtTyK_hlANw_1796878149
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9CE46187EE84;
	Thu, 10 Dec 2026 04:49:09 +0000 (UTC)
Received: from snishika-thinkpadp16vgen1.tokyo.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B196318046D3;
	Thu, 10 Dec 2026 04:49:06 +0000 (UTC)
From: Seiji Nishikawa <snishika@redhat.com>
To: paely@redhat.com
Cc: paul.ely@broadcom.com,
	Seiji Nishikawa <snishika@redhat.com>,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mkp@kernel.org,
	James.Bottomley@hansenpartnership.com,
	Nigel.Kirkland@broadcom.com
Subject: Re: [PATCH] scsi: lpfc: Put Fabric Controller ndlp initial kref only in UNUSED state
Date: Thu, 10 Dec 2026 13:48:58 +0900
Message-ID: <20261210044858.2960240-1-snishika@redhat.com>
In-Reply-To: <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
References: <20261130073409.232816-1-snishika@redhat.com> <CA+dkvxQ7t52q5iyRd=uLrQrP+7paGY=6GQq48O2gOJGKUXHWyg@mail.gmail.com>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

> How was this uncovered and how did you test the fix? This has been an
> area of focus for Broadcom and I need to test it.

Hi Paul,

The vmcore analysis revealed that lpfc_dev_loss_tmo_callbk() hit the
NULL pointer dereference for DID xfffffd. The log shows that the Fabric
Controller ndlp on the crashing port had NLP_DROPPED set and refcnt 2 at
rport unregister, while the one on the other port had refcnt 3. The
missing reference comes from the path in lpfc_cmpl_els_disc_cmd() that
puts the initial reference while the REG_LOGIN is not finished.

This path was found while looking into the NULL pointer dereference
fixed by commit 8dbdaf88f4b9 ("scsi: lpfc: Update correct ndlp refcnt
when rejecting an unsolicited PLOGI"). The NULL pointer dereference in
lpfc_dev_loss_tmo_callbk() happened again on a kernel that already has
8dbdaf88f4b9. The vmcore of that crash showed DID xfffffd, not DID
xfffc01 as in the crash fixed by 8dbdaf88f4b9. Starting from this, the
crash was found to be a use-after-free that comes from commit
0b8b15a0b74d ("scsi: lpfc: Modify kref handling for Fabric Controller
ndlps").

I tested the fix by building it only. I do not have lpfc hardware to
reproduce the crash or to test the fix.

Thanks,
Seiji

