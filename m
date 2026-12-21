Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797890621;
	b=kB9kooHDs6eiB9zxmcFkgntOnHnTwu6eBqcSfYcOn2uwK4Rs+qfLImua6sh8g7z3Umje
	 5MPigIEImsvawhJ73TwdS9h2d7UKzXEGUPgOe9IMXslnfaA8+S6x9HNngsdoLPMah5rLa
	 LwBOcdVTBk8R5NWck3kbscn6rDBALoP9U3mk/+0DX8SsZkaqQpgSdkbhjcnDw69oXhNOd
	 SPIvVSJkbVK3fBwO7Pw/3VGniZWhSrW97wf3ATLDyHWgfbtBmIneLXhtAsaqG+Q0OjSPU
	 XK0VXipnuMbJGZVY25h+NX5YVzYDnbdIDEKboKxG73rKD0XP/Y5zmXFGQFrk2lQpGSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797890621;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=a4iotBoPVozbS6ZZdU9xK0jME4E5+ypjZUBSlXc1Z+I=;
	b=YOHlDQHSLQn/NZ55IraiTH7Xunq9JslGZmVEDljE3FNwW+q9vV6x3V2SsmBfTCChd7NQ
	 RnSgCU3zm7/FrVlVj3tsv79TKy57SzLDui/fKKOx6jJI51THCq2wW3Cvu3La1rShC9hbQ
	 uXI4ofvv4Dhbi9GdaRQHAH8X9N4M/zRyRFfkpcPWiLKczLGdi4XFW6njtE8jYf4Rz+Vdx
	 WwwEmjM6PAOaInTXcNriFMy0aM1PIDgKK/0LPvFSBDxWKWeVR4YpIEkGGnDs4ScQjDErr
	 /+819lZt17Rw7QHg0l8MyGJgp9RQp/iF3n+AhqHxPLftcHNt+XzC48MjmMq24MgwdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyAdO8Vb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB19C606A31A;
	Mon, 21 Dec 2026 22:03:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyAdO8Vb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5EB1F000D9;
	Mon, 21 Dec 2026 22:03:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797890621;
	bh=a4iotBoPVozbS6ZZdU9xK0jME4E5+ypjZUBSlXc1Z+I=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=gyAdO8VbNJb2mu2OLrDvR6/2UeIE8aFQLFFzU/bFdIoph5BlmS++/MxxKCFqwB9Qp
	 stwD4VpWOmbWnkKqbRRcbTY4dHsdCvpYckw68yDl0BOht3RslOEyEISXkeEytoxNWo
	 UItaFO5xtVhiKLMKQo76LlyDB+nTxBGXmSrZ0+82O0+/64Wi10aK1WnuiBOrEJUo6m
	 RsrXnw4H6mOIQY/iIa/gasbnoFHiJe0MPpAFhC2kv7IhHM1C47Aq4O7I9LSbKvoBUO
	 npfdWw7YYi9dsr5HmwPbjkOGqxtT6ADj+4dNQlyyIt4t05JZxNELyScEVixmxv5GAb
	 Yh6ZtyTdjy6bA==
To: luob87709@gmail.com
Cc: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,  "Martin
 K. Petersen" <mkp@kernel.org>,  Bart Van Assche <bvanassche@acm.org>,
  Douglas Gilbert <dgilbert@interlog.com>,  linux-scsi@vger.kernel.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] scsi: scsi_debug: Fix debugfs fail_reset UAF and
 missing .owner
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261217033747.496-1-luob87709@gmail.com>
Message-ID: <yq1ld5ixpe3.fsf@mail.kernel.org>
References: <20261217033747.496-1-luob87709@gmail.com>
Date: Mon, 21 Dec 2026 17:03:40 -0500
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


Bin Luo,

> This two-patch series fixes debugfs lifetime issues in scsi_debug:

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
