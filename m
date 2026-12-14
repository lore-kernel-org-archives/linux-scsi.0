Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797233956;
	b=vg1yQmDuAuY2XWfrlu56KKntjXwnRutQ7k7ax9szGk39GU02FF92ogLtO5hF8Jc5VmAp
	 6QqrUMhvPZ8Q9kRnIte8S1HJxvnrfFKpcysCBoDev83TGLGVyryaQFlGM0xk9LGvJsCuM
	 wRZXoJlMVP4omBRczVdoJFgyNa1/fVoiu01hXj2a1nDavYjCc3UIClR2HQ90T1dl+nqp2
	 JjUbkzf1PN/bPJnUWx+mLEOlqDzRiJh6RMHdxKeNKYwbZl5TEX3p2xTH+NUKkDAiM3M/K
	 ufkyHGQDfFzfRGXWXR5xEd6HzdC8Ji8Q5BBUWxa0DQqph4Zhr7qT9NIyrCn0aOce2ww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233956;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=Y8tYWo1dYEUn38OD8seKebrFoIoez688b6dVOH05YdE=;
	b=gqGcVUiuChcYYiwtmp+hy/TYahdCwevJmjGo3ipjQTKn7Yk0+OqRGqDLYm4vGSbbS9IC
	 vlFJiFt/7990/MbdMLEjYV8cJrEzzDzT4nBm0TNs7n/8Zbh16rvRzohyf7aLDuCrKR810
	 nRiqhAP42sg0LFYFBEbbCgnZXHN6ANdTU6ruSovHLl7nDcUpYIhf7dohe7jeSzoQpZsH3
	 afaZOGZIg3EnM66Om+op6MfsCNb/K/dinFVGALrsOmQLo417deZNUDDKJTNjm0XOV3iDY
	 H53dRqkV4Q+dvTYdZjjvb+S6p/9ZNhf/0Gv/vfyhjDFwkmB1cacvKq0dor3qUX9G72Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RSMO7EVT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CD8606A31D;
	Mon, 14 Dec 2026 07:39:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CD8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=RSMO7EVT
ARC-Seal: i=1; a=rsa-sha256; t=1797233912; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=FHI8t4lDskq/Vg+c4hlrqncFEExOTmecbJINvN4Oz8VgfT2FSGpMw1e2gLiIscPWy6rMEIdTdofrmELJFFWbwjIWhMcyhzqt2QDVAtyBnYdpvr4Rocu0JsTttd0GXnDYHqtxXm6igq2L53EpCtG+9qE7m7B/6AQQ0HDU+UaicO0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797233912; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y8tYWo1dYEUn38OD8seKebrFoIoez688b6dVOH05YdE=; 
	b=Sx/cyK5R4XkFHKpb3E728zX2PlxW7yp8ONuwL8oqWDye8jIYuL5/EgETfN29qIxEzhgbcDkJ7h0xUT+vuxbgUJ4DLN5RTzLecu/ZRt7xBziz4yv+KbVCloyjINll/DZI9QdExkfFV5enwi+R9C3x035VCr10dOWrFYTt4Nc0cXc=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=RSMO7EVTwbVOrww74PnE58r8XRYZAWzGPPGVA4wn33/K97QamBfqiUYMD+rDV8J63zi9BV724Xt5OpVkW6Yl6p96d4UqNFHI7tmi6xeWA8eGdomPlGbF3HBCenNEEdVcKyoh826fyGX1pi6vLdLVGQG2n1hBwF3S/1lwCMQFjjw=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=Y8tYWo1dYEUn38OD8seKebrFoIoez688b6dVOH05YdE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797233911446480.4181206576068;
	Mon, 14 Dec 2026 13:08:31 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/2] scsi: ufs: qcom: Add Camano UFS support
Date: Mon, 14 Dec 2026 07:38:23 +0000
Message-Id: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
X-Mailing-List: linux-scsi@vger.kernel.org
List-Id: <linux-scsi.vger.kernel.org>
List-Post: <mailto:linux-scsi@vger.kernel.org>
List-Help: <mailto:linux-scsi+help@vger.kernel.org>
List-Subscribe: <mailto:linux-scsi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-scsi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-scsi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0MT3eTE3MS8fN3StGJdAyNjwxSjRONEE4MUJaCGgqLUtMwKsGHRsRB
 +cWlSVmpyCcgEpdpaAAhgQK1uAAAA
X-Change-ID: 20261214-camano-ufs-0231d2a3a40d
To: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the UFS controller on the Qualcomm Camano SoC (e.g. SM7550) and
power the UFS down during system suspend, as on Milos, since the UFS PHY
loses its state.

Tested on the OnePlus Nord CE 4.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Aditya Choudhury (2):
      scsi: ufs: qcom,sc7180-ufshc: dt-bindings: Document the Camano UFS Controller
      scsi: ufs: qcom: Power down UFS during system suspend on Camano

 Documentation/devicetree/bindings/ufs/qcom,sc7180-ufshc.yaml | 2 ++
 drivers/ufs/host/ufs-qcom.c                                  | 1 +
 2 files changed, 3 insertions(+)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-ufs-0231d2a3a40d

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

