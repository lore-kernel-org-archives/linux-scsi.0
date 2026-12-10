Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=23.251.234.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796894319;
	b=DGLXfOtL34jrKJWbgN5zCNn7FyWkVZnAG8LiJ19KftQHzjpQJbw2Ffnyf1rNeNik9svp
	 LgJ/knSS16ZGJ7i+oluaNCAcTkUyfU/PnCJVAz7BWcclO7lN93CetP7c6GoInYrNcDn+N
	 C+QcdaoNHkf+qpivg22BkM3yzujuXZdiJXYKY9lSir5M+vArLf0f+laXEs3FiYj7XBOh/
	 j5bESbBixrTZbKBfSkVGoOvfxa4bLk4GAdoGduJdPfD8kzXaNq91wc3SPYoHwt+5P2j+o
	 kkE9yZjyXSPlQnZrRy1l1HbDQhUAsNXpXNe+i8zvF/1hOO9Cpr5Ww8+IPhN+F07ohNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894319;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=42/W46srtilHZRmX9d/381KA0bzhKp2E+gSH0LgYEjbbprVYIWtFM15vXcILz9AseABv
	 ByORpPnouSYPYAkydUW9GdGXYr7/fOrKyiXAZoK3i4uY6R/IyCy7+f+7ezF6TTMUEKia4
	 ngUOtaRq0bPFByxQ1gOGMFWWfFrYMk38d4PCyRxi15ZZPxgB+EcrWe4DShEVH3Kzxxkcq
	 NZ0Sf/uNYfXd5oaMwVEWztgceGl/jN42oHTy7UWgYQiPyOknCgDDPtkr23Ddfs+T/zJvB
	 H3l8bAwAOxHTvi/8P0pTPWMt/tHrJV79aPM27qcsA/pM4psAKVVEDDQbVKZ4azQbWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailservice.com;
	spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com;
	dkim=pass header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=CVxa2r92;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=n3H6XBVg;
	arc=none smtp.remote-ip=23.251.234.3
Received: from e234-3.smtp-out.ap-northeast-1.amazonses.com (e234-3.smtp-out.ap-northeast-1.amazonses.com [23.251.234.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0107B606A323
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 09:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0107B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailservice.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-1.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailservice.com header.i=@chinamailservice.com header.a=rsa-sha256 header.s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n header.b=CVxa2r92;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=zh4gjftm6etwoq6afzugpky45synznly header.b=n3H6XBVg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=dhsz5z7vkfw4ydv63ebsk4cxzpnfwm3n; d=chinamailservice.com;
	t=1796894317;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=CVxa2r92v4P7wZ8AisnupQc6I8o5d34Iv59gfQqBaDVxjmlOaweiP0gfQXVf6c6W
	whWV8MhYgftWaV4WhiF8SgWqqm77fvY9qW4u9TRU6HMmbHgn9QMOBMELiX2X9a7fer0
	m2y7jRYuUqKCtHqmZYEu1et01loeoK60FkT0KXgN3R+w2zjonQj690ckM83uY5gNcYS
	4ZyKHhYdAOscNp4xzk7Pj3Fpz6rdmpTX2PlL/4+8LvJDMZLcq7DoHJpJ3OVK9oadqJk
	4TdPSmqOVM63NlUdoM89rNCbIOLAUl1hpc9O+BcaRBPgO5Bf9OaQytt/Ww0th1iNqSS
	DnxPgWPzKg==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=zh4gjftm6etwoq6afzugpky45synznly; d=amazonses.com; t=1796894317;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=6h2XVly/t+youWY6YmS8hU1OUECratCnmwz0FNBCcTw=;
	b=n3H6XBVgewKFLn5OgLrL/6d/Wl+hmQE4rrnxmlu2uu+nDBf/2y3gpldfhw97Xoe+
	z9EQgh9w+kTavkHGoTbRTViBDwXuN1UIiPS2n9AUZat022B3pp02wM2cbnyOWFtyxJg
	trNhrd8RwP2bWCPsBV13CLDOXJNA3wG4/bcgQWuU=
From: Customer Care <care@chinamailservice.com>
To: linux-scsi@vger.kernel.org
Subject: =?UTF-8?Q?Scheduled_suspension_of_your_AWS_account=E2=80=8B=E2=80=8B?=
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Message-ID: <010601a25f3f5c83-1d8d5517-b82d-49f1-9403-5d8fceae9786-000000@ap-northeast-1.amazonses.com>
Date: Thu, 10 Dec 2026 09:18:37 +0000
Feedback-ID: ::1.ap-northeast-1.Ft7eluOYmSKQUkTcnI8PM+9Xat6Asi8qc1bS/8WgUkQ=:AmazonSES
X-SES-Outgoing: 2026.12.10-23.251.234.3

Hello,

An unpaid balance on your AWS account has placed it in the suspension queue=
. The suspension takes effect on 15 December 2026.

Sign in to your AWS console to settle the balance and remove the account fr=
om suspension.

Kind regards,
Customer Care

https://us-east-2-suspension-notice-c529.s3.us-east-2.amazonaws.com/account=
/suspension.html
=E2=80=8C=E2=80=8C
