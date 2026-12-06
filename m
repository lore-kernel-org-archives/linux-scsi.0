Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796521727;
	b=Givnio/pQSurSjpHKlEYisfF5KWGfWSVeOOweOj3xwDvQ8NxWWXRn/sLeShITySWBwtO
	 1WBCB2lXaWUIaABOEkzWfTQv6g9S0xA48ONUM9m5NVBJfaR5r49PNDqt6RX+DmM28EbPc
	 zom8xVyoFTqzRG5474iEmkZQaFIvpXQbmyn8UcxxjMkUg/otowiAjdCWkPE3xljBpI6Jk
	 BBZRou/mx7eI92lY4TEf5B3PBx1of83xoLh7fk+Mwlv2MbjcpoRFdunKEJTZMbfbZg+SP
	 QoGgSp2v+WmV3OjFBh+xG5yi7Ul8stjcKqOWcr09V8G3sAKjVzKctwFMVtCb3ykRoqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796521727;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=a4pMKIL7oK8VV0yDq6UK/CxuIVQUnU5HMnmAAvrqM8c=;
	b=Y37+D/6hGcpHybATQpKDjbu58iu0HqXZb5zK3yrw7RFi25m70uBVtFAxc8AoDAXZYFQ9
	 Sfvgb7uhy5mIhEzNurebWPs0MtsJLKF005De2KESk8Qd60cHYvz+Pej/I59DSizAA36h7
	 /e3ZOZqdZL7BAteHzB8EqTigLyCiSU7VmrXtmcz3aKFme/mSXkXzjNYO7FjAh148LFDXy
	 V3TVXGc3/04OeAl2Lrrcqudtt7i5opIYYFag/Wpx21RXq45BrjjaQ+P17woA0BRmpt+12
	 /Z0lw/Ca3HBMD2vqEmgBfsFg4VKpnHA59BMIk0rC+SSktcUToM3VNsU44A+2MO/uGwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D+/7XsiS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FF77606A31F;
	Sun,  6 Dec 2026 01:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D+/7XsiS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80EA51F0093B;
	Sun,  6 Dec 2026 01:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796521726;
	bh=a4pMKIL7oK8VV0yDq6UK/CxuIVQUnU5HMnmAAvrqM8c=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=D+/7XsiS2CfBofEl/sXEefc+JzOeDSgIJZ1KZuQBKqYCVcDlpfJJdJN2JOEyNlrVA
	 gQI+UZfEWlqCQJ+Vc5G/59CPu2i+Xazp7E+3s1E9HEpC0owdJU9x21kHMBsJ94XuWH
	 4M4mc6SDRgf5Zmgn8GVPD5+mTTv3FIt5vDsuDMeJIWONFPzxdQASALREzgf9z/7rt+
	 jxzeHVl4MGsIk8DRPj5yat8/YSqZwzyksrvl9ZryPVUOIsYPqwsY24024TQoMtooI/
	 HsoQnrISSVqLJ8C5hAAEn0nxCbQq9rnvucGeJsAH3+llkQpzpCEL7HYgpq565GiUyD
	 Q3IlYRnR9Q2Ag==
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Ram Vegesna <ram.vegesna@broadcom.com>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-scsi@vger.kernel.org,
  target-devel@vger.kernel.org,  linux-kernel@vger.kernel.org
Subject: Re: [PATCH] scsi: efct: Fix potential use-after-free on RQ setup
 failure
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261112-88a3a7ff32-scsi-efct@mail.sdu.edu.cn>
Message-ID: <yq1ld63dvri.fsf@mail.kernel.org>
References: <20261112-88a3a7ff32-scsi-efct@mail.sdu.edu.cn>
Date: Sat, 05 Dec 2026 20:48:45 -0500
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain


Guangshuo,

> Receive queues are linked to their completion queues before all tracker
> allocations succeed. On failure, the RQs are freed but CQ teardown still
> walks their list nodes. Publish the RQs only after all allocations succeed.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
