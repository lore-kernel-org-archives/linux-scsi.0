Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.195.37.255
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109000;
	b=e2kvNU0Dqcl3+jXeIA5MQy8efkVpyc4/hQvizs5T+MxN2Ra6C7IAk1LSVFnVTU9Xt4qQ
	 CbcsazCUr0CRfMnceLpjH8GFIh7fsYvwJQ9xuo10789Dg98TU077LWDNbh/MtDIQFZRS+
	 /St/EIkJS4m9Bs4whWB947RQyV1ebpsfuCu+4oMB11MN6y61z1aNgaY+S+GxexW7h2Z7o
	 Sy4gg4Mj0m3xfwueCYj2etYO0OynwbQnhaoh1KYtfVUmHuX69WW4F40N9nL6gQRsrn+Fz
	 qY3SYFQNj+rA4szLotRpo8YVUmES8yBerwErzyoKjr/AraDPPNkYUFthGgyQNTs8kwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109000;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=WCf2KkiIIphLsp8H0V12XEe+U7u05hyKMMBnTb8eO7E=;
	b=MlHVOnk+G0wHrB8h6Pgk4mmBMMTzF5SBP+2NkYA8m5icn+LwmGKc05pG6pOK/JXuXWzg
	 /26qQVkMUzySHUP+PIB3pQqGhqWPe1BXzS/IvXiVvtFG1jlwiPEnjVP34XPkuniHiT7Hz
	 bVfxcUa9vI2HSZvK2BPlj8Vi01r8djuyDN1OQmj7QGk4ihpRJkyKm0Mmdgv0aeb/rkBM9
	 pi7ozM9qEbrueOw/ngzEohmSHcmbruj3yCafJiyogPp1mrX17EpqR7C0fBO5f4n7tM1EO
	 VHREOizfmtFacfkGKS0kLS7q/O/+OEZCiLe0AQUkfD5ynLguvcAH6XuMz/QPUVeXl9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dreschner.net;
	spf=pass smtp.mailfrom=dreschner.net;
	dkim=pass header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Ezp10kwk;
	arc=none smtp.remote-ip=159.195.37.255
Received: from server-g12.dreschner.net (server-g12.dreschner.net [159.195.37.255])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28C40606A320;
	Thu, 24 Dec 2026 10:43:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28C40606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dreschner.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dreschner.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=dreschner.net header.i=@dreschner.net header.a=rsa-sha256 header.s=202602 header.b=Ezp10kwk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dreschner.net;
	s=202602; t=1798108998;
	bh=7PjLS3/qh6XJeVifC/gKWSfF6HGR9OvcOrjO2ljnm0Y=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Ezp10kwkeoievfSoieP3myU2ZLa+AEvDrzIilW+faZUOwCW6+a2CFbe+IK7q8mauM
	 1AWsIrh6R2FztVcI6Xwnm6ZmeEGj3lniOrhsP9M6Lcpx5f14YU4onCPCUY6R/8hDsE
	 M+Uaa6f9TMnuE+z/CueVvMJaJh4ppVvMs4yFj2b3d+AIAt2Q8+jm+//zL59MsIWuQR
	 ufp6J7Zz01Y88OdC6qoINo3yiQomt9RB2RVqw8Uj2s6ALXoKWY0Qn3CgyHnJSOOQBv
	 nBplhrfrXFEfe3/VGfKGh8zhsEeSUuzeulAstzc/m8D9kEmVg/iwH/SnVC4PIdCJ8E
	 Q/8a8hRIpo7q1Ne7/PkZfSt1NmXa/gdZ3SLifTsHvcNIej4bCb3gMucKJAf69YJ7uo
	 zABc/yZOqa8QUqOkWpqjC/VtVu3v0j1e+9HK6KvwLc6bZE+3Ep6LyxFbfj8pl1rPFf
	 4neTNK1cQQtjd5WjZLZAsTlaiLiME6ekX3R2ah6fnHTCdZ65uEO1jMKd3cb9316qC+
	 ussEwRXc7/gzbp+3vKOGEn+WquQ3xancognKySdoLypOzyvMNnPIxeDXMyp2/luCZZ
	 JKj8f69WXixpnijJryE+EggXej2tfWTHocWmNl2imTe+7U1GWAG0zEEOM4GOhR9aqB
	 kA7m3+ZRYoEWcwM0/iDFmRmo=
Received: from [192.168.100.143] (p5dc2d0f4.dip0.t-ipconnect.de [93.194.208.244])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by server-g12.dreschner.net (Postfix) with ESMTPSA id 2E3005F7F2;
	Thu, 24 Dec 2026 11:43:18 +0100 (CET)
Message-ID: <85e19e38-d64d-47c7-ac3d-e88013d92299@dreschner.net>
Date: Thu, 24 Dec 2026 11:43:17 +0100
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
Subject: Re: [PATCH v2 2/2] ata: libata-scsi: avoid stalls when switching
 between PMP links
To: sashiko-reviews@lists.linux.dev,
 David Dreschner <kernel-2026@dreschner.net>
Cc: linux-ide@vger.kernel.org, linux-scsi@vger.kernel.org,
 dlemoal@kernel.org, cassel@kernel.org
References: <20261224094406.3659364-1-kernel-2026@dreschner.net>
 <20261224094406.3659364-3-kernel-2026@dreschner.net>
 <sashiko-outbox-287172@kernel.org>
Content-Language: de-DE, en-US
From: David Dreschner <kernel-2026@dreschner.net>
In-Reply-To: <sashiko-outbox-287172@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Thanks. This answers both reviews. Claude Code (claude-opus-5-6)
checked the points in the source, tested them in a VM and drafted
this mail.

1. device_blocked below 0: right, 13 to 44 times per 1.5 million
    commands. v3 no longer clears it: libata sets max_device_blocked
    to 1 and does not need that. The speed is the same. 7 to 14 cases
    remain, because scsi_finish_command() has the same race.

2. Lost wake-up: right, but the command then only waits for the
    delayed retry, as it does without the patch. With the race window
    widened to 300 us, nothing hung.

3. Waking only ap->excl_link: with three devices, that was not
    faster, so I would like to keep it simple and wake all links.

4. Second attempt: right, but the patch is still faster. With one
    read at a time on two devices, they did 5,927 and 5,924 reads per
    second (without the patch: 5,258 and 5,164).

Damien, Niklas: I will wait for your comments before I send v3.

David
