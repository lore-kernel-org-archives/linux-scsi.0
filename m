Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895786;
	b=gqd09GRAWkGw1jxQtoy5Sm9WIpWvZdo5J85DZrNsq7YO8oNsDmkQsBw7on9uv9dZdO6V
	 s2/oMn7U044S4GYOHHZFIfH+zB9YRpKXi5veSPHK8daNafJ9Fgn4Uxuz2nn5FVMxvyCkP
	 4jMwOCVWPGwMjUPAmZ3LGMtsp1BLcphdTGx9CAbBtzcyTS+yR9mBYvttKdRm7bRjjKZmZ
	 X3x6yqhsh1jiz0HEBoVCugrhsI4lX0WpvgprpsYL91L7xyl0DroMuSyBj9wOltT15N6hh
	 VTvgf6Cpq6zAMagbiQEaRb7u8TP159yOaJldXvQBdj3yqgsZEV0bOdIClpiDwjlnELA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895786;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
	b=xZGNjXI684ikCyYCopMZT9++40G9DwDSsAlnHQ5ZDl+qQFLvDCJCIsCoFtCb/UDpZPlM
	 8dwYNnzfAy6keDtTL+5vAZBJOLjgoLL67j5NvdX4/VWXGK858cCe86T7mBiayGRllU51o
	 Yl2umwcMyBS7Gp5lAb3dXYgw363pGgLPDF9n1Mrx77fhMpA8v3QDeZop74CXZpcPw3BMr
	 p0d4fRYPpURGl2qW9VK7EJ50ECnybpSTqaMHpQmBMuHzfKpU71IanOxVG9owNBuWOYmZl
	 ZVlLksnhHg2fTlIKydMZqx89X+wsWC/yBP2LIRR71OVLwi4lB7MiJ3j0Cek3TwCQbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="Qh/NXL9p";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6638F606A323
	for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 09:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6638F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Qh/NXL9p
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so296841f8f.3
        for <linux-scsi@vger.kernel.org>; Thu, 10 Dec 2026 01:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796895785; x=1797500585; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
        b=Qh/NXL9pL2SHum+8uN1Nkca1gfh8ALemegFh5/4je+tlQwDuZXoDoldTbLiq1QiHRr
         b8k+Q59fZUKQwtWldCw1ayUX/hL9HygEPMxfXTP5ZZFBdNn/laXJ1vUgx/iwLilX8Rvn
         rRCXmvvwCbAugZ7Ks2BzNe5ujnW9GMpTJWJn0KX3Ky5tb8CNlRlOj+4E1ASqlW7H29bm
         E4ChMlqG3Ccpp8C89NZe/ro2dDVr4dFaxiiRoFUXu4cxXMekelcar/H+BSiM2XHe+D99
         auAHQuQA2I8N4zme/mk3/iUx6T175nOnlLmtzgpyHcQNOhXSDczo2U8o9p5pH2xcZ0gi
         pyEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895785; x=1797500585;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K1RVQdEStNAemUNey1nxoyPdBjaOWWluVCWOtBqRPOk=;
        b=yCYy1UBK8Esfwk64GByUOcz1bALVQMYs9OBuP7Z03NAqPrs9OlbPboD33Rtla6zrOQ
         uttPA8oDxP+FDOOMfGVY3UkMfe4tckyqM3Qknd1sB8D0oy/v41C27GQof4Onrui0n5dB
         E0/5zjDVcm2XSrRT6xsoJ5+dAAypX9gL2Nl4mZkVXiE1IAmtwBl+eo8eC+/VC6hAGoLp
         /69DX9Qj82Hic1G8uNsddqVX5cOBshRtS7vHvQOozyMJiRQeTv1rNZuv/OOZyFSFANQK
         s5Mo0+ZdpNoW7nB/sC5vG35FiGbL+OZq27UErmvwJbn4R9O4lYrE65feIvv/UPJoGdbi
         q1ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHj60Rm6cOlQCTtTPqfkYN54rZKS/eMazQcBlE7UrGeuGKmnUbqax3IsRy6wLDbDSjEiHNO28g3Om/r@vger.kernel.org
X-Gm-Message-State: AB4q+uE2YKGsNMbE4Iz/8i2bQVjQXBYXziDadQ+Sqd5SINyrCCz9jXs6
	LX1WLttzw5V1dpUxS6AEIStFjrxJqlYxmQgZqq+7hhEfeBdxGIlLBWv1/nBEUKjVm/Ws/CjivFX
	leJGn
X-Gm-Gg: AZFdTZcsrPgiVQle7Vx0Dhti6MaQ2eyflffqzux8f4TkEdOYtgcOYe+WQL1Qx1xJ9F3
	COtSQr7DK46E2GQg13BFRMQnCoaQ9jFf1z4vKIh58V7fGIlw1p8JBB6RbN4etRubr+f5fSE7W8G
	tK5IRylAUEs9UCRLbZ80u9rVuoNQo2SoR9ANWZC8A1i6joahkNjPZyPe2K5gkA0rA5tlbfIMs5U
	XbUBMOSCoO6LyKTUkWlomSMeQqdXSOSMzJljdO54PjfoWqXiw74jzwx5lEjffJbcU/OEnOW0hhT
	Hk3zVjatkUUXyDzjDiFOg1/RhN6+ikmTZG3k1mbhFXhty9S7IwoesCsMSWYBwNG2rdrZMGniIbQ
	m8P4QPY6qUzhwNB9MBTgHdBen8NKy91mxKspGSgLqvADwX5Xj5WHGcOjKPsCPyIFMgsOhCTlwv7
	JoJ58t8v3cqYfugAApQDHGklCqWH1MLYL99On1hEEDUWJJ8KTs3kprHcwbyZLPbgaPFGDQ1fOqp
	h2yq8LQQitGh4Sm+D4iGZ/DMvI9Ikh55C+4CQ20Rx+2rXbglPOOz8aHHKhur9ruyrz7bSHXHLFR
	R/WAxm9oJqzQ/2dZFc+Oowu7J1T1EpYOpfEZnfXkCo2IhasqLBN/8Az0ntRa9gKxOVZDOQ==
X-Received: by 2002:a05:6000:454f:b0:4a4:6f81:ca15 with SMTP id ffacd0b85a97d-4e045b74f20mr7394724f8f.15.1796895784807;
        Thu, 10 Dec 2026 01:43:04 -0800 (PST)
Received: from ?IPV6:2001:a61:139f:7d01:401d:742:6d71:beab? ([2001:a61:139f:7d01:401d:742:6d71:beab])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm11279314f8f.25.2026.12.10.01.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:43:04 -0800 (PST)
Message-ID: <0dc5d9a0-8b15-4d5f-8f01-78a71a281fb9@suse.com>
Date: Thu, 10 Dec 2026 10:43:03 +0100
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
Subject: Re: UAS: ATECH 11b0:a019 (ProGrade PG05 CFexpress reader) needs
 IGNORE_UAS
To: Andrew Hunter <andrew@hunter.camera>, Oliver Neukum <oneukum@suse.com>
Cc: linux-usb@vger.kernel.org, linux-scsi@vger.kernel.org
References: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <16314B2B-05A0-456B-85E0-AD906C75DB5E@hunter.camera>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 09.12.26 21:58, Andrew Hunter wrote:
> Hi Oliver,
> 
> The ProGrade PG05 CFexpress Type B reader (ATECH, 11b0:a019) hangs
> repeatedly in UAS mode during sustained reads. Roughly every 35-40
> seconds a single 512 KiB READ(10) never completes, hits the 30 s SCSI
> timeout, and is recovered by a device reset. Transfers stall for ~30 s
> each time.
> 
> For disclosure, debugging and preparing this report was assisted by Claude Opus 5.5.

Thank you,

before we swing the big axe, could you please test the quirk
introduced in this patch:
https://lore.kernel.org/linux-usb/20261009081225.304319-2-luca.cecchi.info@gmail.com/

	Regards
		Oliver

