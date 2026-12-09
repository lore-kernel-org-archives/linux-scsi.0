Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.61
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810742;
	b=CaQZe8+DmmcjTskFzmeUHAC9tF8gOGkumWJOlYZW9m/D0SU64OFZaaDhrb1CSBrK//O9
	 IxP5TRS7QrJZOITJekgLvljXa0f74ef200GxReFSZtZPtfelK1opUSD/UINu4B1VlaIVD
	 hXJVmxuFF+U7T1m3JNJMjmdZzkAwclCxC1VkT6RwjsNRw3rNMlTXGSP17UBZ1SvNpxAcN
	 W0qj0knUT+xuqHhozWZy/BygpxknD0lTTa+lFzub4yhV8ySXMvMbcGZEtUWwkD7fjTWLy
	 IWJgcLaVPgM7h9eNxhzU9YqMTgowFcekRrZ3O5Y8XA1Ex0tAEVybpFtbTdjz0lYw05Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810742;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=Wqqn6UKHqsKbOSSGLUjj/fHaTn7sPQZU2kYr9jwaIJhMEMrR4qKJ0vgK4yG306UhaCXy
	 a3IwQO6y2S7jJ82VMqpduOs/lKh81qt1f0mlXvfcpy2qAf9dCLUk5FCzh8eEuROmAOG9v
	 BxaHU9rSbDZKKZinqR13eap2WzrU/1SpKFAnu7SBKW4/9RTnNlELI58uJJfUFsNLMac1c
	 XGdQVVIz6fIjhK2HMCeSws5XG7X+wcbdHSETB9A70GmF7dZzLVIXlj7NvTKqtd70DRDk5
	 CwS055n6r8eYGYIqX7X8FyKHX0GFwnQY9qG09Ze194Sq/PnL7YnsZqYa5BlR9tJKffQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=seaP3v0T;
	arc=none smtp.remote-ip=54.240.8.61
Received: from a8-61.smtp-out.amazonses.com (a8-61.smtp-out.amazonses.com [54.240.8.61])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0726606A31D
	for <linux-scsi@vger.kernel.org>; Wed,  9 Dec 2026 10:05:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0726606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=seaP3v0T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796810740;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=MCpY95wnJiZIy5zKdFTmW3Mie+Eh7pmXuYkaPBT0t4Y=;
	b=seaP3v0TZ4FCbg2+kNu0JbsUAtK/UOswjNtV508JF1eo4fdd+c1sKOgUboQlNfVi
	E3f/ef1nsm565bXT0X3Ekr+TCIGZ3Lfd961yv2KXnv59gFve+UQUSgy70HsXeP2PToB
	XTrZ0IjbR99RE/7gA/0WcZxWw6JBsbtJaue6ozxA=
From: Customer Billing <support@mslogicmx.net>
To: linux-scsi@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8C=E2=80=8B?=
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
Message-ID: <010001a25a4413a0-0ead1497-af0c-4030-8599-777910cb5b0d-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 10:05:40 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.61

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8C=E2=80=8C
