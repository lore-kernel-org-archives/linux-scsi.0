Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888998;
	b=l6pzEProzsDUkO0phnWBFsG55QVo25k80MIGjiAFB1vnzXSS5oV8XSLhCnS8e8unMIAO
	 j4w/aEsN04j9i1Ramum/e/lEW73HNZ7QPmUsQ7PE1nevECmmXWdAZqQqnjEGbrilO8Jy8
	 1mzpGvNDZIJRpXBCI78eF0iogvirfvwBYs3+eg6FKd6KVygRZF41JsFaI7jGaqJ4kS9Rx
	 dW1fpggih2mk2ujgqT1pNPIZMAiKK90twsh92iAw5QsaUeO9fGvwSuNRc2rz96cU5/LHG
	 gahNA+en+WymWNDPkmW2kxmGY3qjxjXm0lTSaubuF8zhPjR+ju7YdpQse5AxdhFMwSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888998;
	h=Received:DKIM-Signature:To:Cc:Subject:From:In-Reply-To:Message-ID:
	 References:Date:MIME-Version:Content-Type;
	bh=yeaJAV27tsuXEYcEGw5iRwVy/jv866Hw4PUTyIbkqc4=;
	b=uEgUKn61JApdlhxNa5p400Qj+o/S1dqy52qzPaIsdMFRqQKx/yEfDckI8askA0VzkvWh
	 kY7p4I2FS6bZeMqxfAoVu3iV2bM3+3HeBE4s9qeTQ0mRST6GMJwiYxsqwU/DQSuupyHYU
	 cVTHDCjJPU01o35IE7/p99UmAAcbTsxcUNcMWZFDd93uvCX7e51Fqlur1fnidN+SpG7VB
	 zPQP3vK7xLiYuiF3BIwmqSsoRjLa425orSQRl7Fm/jxd4jkoEEYtR6RgL7rcGJDMuYtrX
	 riHzWsl8fVsbxKETT+iAl2P67HHwqeR/obcdf7PdlZvJrnw5FWNCbfeMveSebQ8DFNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anADNshI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8EE606A31A;
	Mon, 21 Dec 2026 21:36:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=anADNshI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCB7A1F000D9;
	Mon, 21 Dec 2026 21:36:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888998;
	bh=yeaJAV27tsuXEYcEGw5iRwVy/jv866Hw4PUTyIbkqc4=;
	h=To:Cc:Subject:From:In-Reply-To:References:Date;
	b=anADNshIb0qPISJDBNynP/VdTBUrXBENkvl65JInsQM2jvXgPzNVrUjkq4jzrzWvK
	 Gx7ZwJMuTI6Rmb76qhd8VEDXpJ3kCibRKB/ABmg14RthZm6NghyqrF5h0nN3XdnzM0
	 Gd6M+GstMG8xRNTmNt4g1/svUhBD15oxe3VkW+0aiC3ZrC+Zn3NBZXB1SAidTbSwXL
	 9CYO+ATsrCq07dLjZU2rygzqH1d2vn78zWT8JFLESqSZOEafan/UhBcSfcTe14Lwa/
	 F9ZrMHBWB2OSQl1ui+wfxLqp9leCJCiharD9NFzPe3UpHLS78gHZMsTjMHdvpyJlH1
	 zsH1uvQttYuuA==
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Manivannan Sadhasivam <mani@kernel.org>,  Alim Akhtar
 <alim.akhtar@samsung.com>,  Bart Van Assche <bvanassche@acm.org>,  Bean
 Huo <beanhuo@micron.com>,  Stanley Jhu <stanleyjhu@google.com>,  Rob
 Herring <robh@kernel.org>,  Krzysztof Kozlowski <krzk+dt@kernel.org>,
  Conor Dooley <conor+dt@kernel.org>,  Bjorn Andersson
 <andersson@kernel.org>,  "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>,  "Martin K. Petersen"
 <mkp@kernel.org>,  linux-arm-msm@vger.kernel.org,
  linux-scsi@vger.kernel.org,  devicetree@vger.kernel.org
Subject: Re: [PATCH v3] scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document
 the Camano UFS Controller
From: "Martin K. Petersen" <mkp@kernel.org>
In-Reply-To: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>
Message-ID: <yq18q1iz57p.fsf@mail.kernel.org>
References: <20261218-camano-ufs-v3-1-cdd219ce26e8@inferno0230.in>
Date: Mon, 21 Dec 2026 16:36:36 -0500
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


Aditya,

> Document the UFS Controller on the Camano SoC. It is compatible with
> the one on Milos: it has the same clocks, resets and interconnects,
> and like on Milos the UFS PHY loses its state over system suspend, so
> the controller and device have to be powered down. Use the Milos
> compatible as fallback.

Applied to 7.5/scsi-staging, thanks!

-- 
Martin K. Petersen
