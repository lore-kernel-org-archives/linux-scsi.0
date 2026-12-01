Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796162717;
	b=vgo6I9zXt/l2zF7+uCder7HvQjU7GqbwWQXn0VdXZ14nbL7hZNZjbWsikT0jSTntBfki
	 eTxCLFAO/LUTVqKpWNp4uALmACqk8++XlRXftLTDXc2u2PXq1cAiiKcafzKIe5ycM4YxR
	 MUafiDrPVGOLDrtoF1jAM6pbI9nZkwy9nobEPWIhj0TDKjAcAM/RNsLvxaCBKJ1gNVR9j
	 UG3GEM6/+SSbC96IbO8qJ2Jz/A0vBcjgAe6vdqCZVBImoIazXPxk6SiMBOY2lcmR/WiMx
	 YKe61l3s+lE0AmH+uTiCIfdd6rusDTLCApKsoGmVMyrJUNJbp8ZgDE50Q78NT/thhRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162717;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
	b=YXfel6PkeUeFmUG7eqwXP9pw/T/fSb7YxtixeuS9V/vzK8sOEIveuRsSefPlS/GquWvp
	 K0Xq/BaoAQ16Jf/Bh4LaiJO2uMdPuFIGzRHGTj5NpuM+/nOaukxWGfY745ztg+oNtsfp8
	 IqEADOINQL+chLpuf9xqv1lzFNHRBDNJc71pXE7wyz8RGMLHOJTdQV+xbGJFPzwMcybG4
	 x789xxhwNQErUk/i6gDX7jQVgpL+9293Np1Lq2mwL5IATSzoK8S8frjicyJU0ealRcoON
	 hLfojbrXDJiB8SJ+zJuqjERv27fpEZPLAJIWh0CswkEeZIgJM81OCtTprQPd20aVvkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iokpp.de;
	spf=none smtp.mailfrom=iokpp.de;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b="cw9j5cz/";
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=JhLcxm27;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.166
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.166])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AABD606A329;
	Tue,  1 Dec 2026 22:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AABD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=iokpp.de
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=iokpp.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=iokpp.de header.i=@iokpp.de header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=cw9j5cz/;
	dkim=pass header.d=iokpp.de header.i=@iokpp.de header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=JhLcxm27
ARC-Seal: i=1; a=rsa-sha256; t=1796162707; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=sw6SJ7xHI+b+AaALEizwyuz0E49cXdY5X/b8IBN0+nhn/9OSKlUAApsnagu5+x783K
    VTTwfS3o6+eZzHndTkcRh8Q0kdQ1j1RhH1ToDG/hYKCpIIdmWr32uD2t+QGi9Q99keUz
    raWaI4iLf27tOCSllc75HxGvoxGWpGf8ZSi77B1iaAmmrPLeLsZKiatXrn5Owe2clHWT
    1ph5VYuxzH3izyOKEHd+dkQyWgPIh+xceYP8PrPOYHrqB8dAIi9iPq2G2YK4WDZIMo8u
    3SuI304wb0/b+5LwxOvmCMitvIp4X66uibzKxAc73RxEA1RGItFwNN32QvNdS3dt4W1j
    LUNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796162707;
    s=strato-dkim-0002; d=strato.com;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=OYbDaFwkCJPPPdPeRco+BQx5wNSizO4zCXu7hnAgP1vhLSI6kEKEuPdWrDTuggh+Wr
    OrYNdpOPhPcCEKClHZsBj0yXzc+KPoek4MRDjK5rDG3cNHTAUYjutByQs8FcvFBPmE9t
    nCteH2inZX/6UtHDNKTQMiLKca8bV4JeRAbTpP8gWB3h8QT45BicIdejS3GvnW9NWkFo
    SBeqdvdGBcTQu+/NCP1x6KcJy+m4Pmftj9DBRbIGToUOOPJKLltGv9vdfzN4Tv4orpOc
    kO56nMBNn243U775X5D9LqP4/RQn8PeOrjR+A3LinfwplC6oNtl9G88CDqNCq0gonm86
    XULA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796162707;
    s=strato-dkim-0002; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=cw9j5cz/AirOLrO32idwxAEIhn4OZulFY9ng9cfIHOFsCn2hRtHQV4XN6tWXP0T77+
    vRechHxVgrpvHFB1FSfsK4Xc2Lqbl1Md7lRCgjQChsyjGTcHooIV3n2RQix8AV8iwiLd
    1VI+L9s+Y6ki217wWCtcrRfeAjygz3QFV5AJQtBJtdM3PI+3grcMg6lLO5JzhaqthhBB
    qkWlk5684sg4pQSqTeq97fvClMQ1vZQkH5T0SJ0sTHx/kfJeDIg00N1odvodYgdv0qSg
    ThGFDBRuDr4klfVcpwBGIACLSvioAHOrATj8Gshgy+7QW7GX58xcbR/AdOuVjzAzVOZe
    bTAA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796162707;
    s=strato-dkim-0003; d=iokpp.de;
    h=References:In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=XU3f8iOzysWsUXprwUt22rCfRKOt8VzIxFdJ24lS6Ew=;
    b=JhLcxm27DuxNbLtIDWZK7v6ZDaS2lr7KKu2fXclN9tZ6uuy0ydGaf+SaJQ+QW8rZC6
    M3npEbrNXY43HDLAtgDg==
X-RZG-AUTH: ":LmkFe0i9dN8c2t4QQyGBB/NDXvjDB6pBSe9tgBDSDt0V0zNriHg+YfT0rGaTpIu++O2HyyoWv89AKAzEkiYH2gtx62jN"
Received: from p200300c58723295852e3539aba750046.dip0.t-ipconnect.de
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id z831ad2B1M56ykL
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 23:05:06 +0100 (CET)
Message-ID: <5218be808d6cdd2f888e6dfd20361b4923a80a70.camel@iokpp.de>
Subject: Re: [PATCH v3 2/4] scsi: ufs: Add UIC DEBUGSAVECONFIGTIME attribute
 and its field masks
From: Bean Huo <beanhuo@iokpp.de>
To: Kartik Rajput <kkartik@nvidia.com>, Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>, Rob
 Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,  Conor
 Dooley <conor+dt@kernel.org>, Thierry Reding <thierry.reding@kernel.org>,
 Jonathan Hunter <jonathanh@nvidia.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Martin K. Petersen"
 <mkp@kernel.org>,  Philipp Zabel <p.zabel@pengutronix.de>, Bean Huo
 <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>
Cc: Thierry Reding <treding@nvidia.com>, Uwe =?ISO-8859-1?Q?Kleine-K=F6nig?=
	 <u.kleine-koenig@baylibre.com>, linux-scsi@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-tegra@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Date: Tue, 01 Dec 2026 23:05:06 +0100
In-Reply-To: <20261201-tegra264-ufs-v3-2-1d04d40388a4@nvidia.com>
References: <20261201-tegra264-ufs-v3-0-1d04d40388a4@nvidia.com>
	 <20261201-tegra264-ufs-v3-2-1d04d40388a4@nvidia.com>
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
User-Agent: Evolution 3.44.4-0ubuntu2.1 
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


Reviewed-by: Bean Huo <beanhuo@micron.com>
