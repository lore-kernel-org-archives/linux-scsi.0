Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416903;
	b=JepIGI8y8v4yA9T0we1hIpawfS9dLI7DrrqjZ8oBZAQ9qXjNhmuNXUlCqCJxXxMKIzv0
	 U+VI/G+Pv1U3kPOkEH/yWVi/7LTOCH0Ke9HAUm64x6URXrHfhbtInvbWR1iI34KeQ5I3I
	 RY05KqbHiR45Tg8OWaEcrSsmK5eXIfp5s+PDVgKQ1PASULrbew4zQYiNmyie7gxzSgfwP
	 hKmA8kLHPSTdaFi74qqLzvahOvde6CoeQJdbhQw8lxR6e7g3L2zV5vN0AiLUnxWPxs+i7
	 Pv+n4lAX88/qARLsZwCid1tiW8aB6htkqGEXX4inTSozkDTO4W0XaMOwK4oolVneUOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416903;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=7hggIQ9dfEF0dJ//DUnURG9iEKDGmozXn4JgNSLBGdU=;
	b=h52zw7VCUFRB+R6mw+rfFp3NgWwQRLlzEpcI4z776EzQKclTL3aHVuTBvLEqcVlR6flD
	 MgmPcNQwaH9tqyKZrvjDDQZRYKt+jzWGTgsZVypjG6cJhwpbz8yPypRoBPw3q2cUlvSn/
	 MrYdYK1tRl8khyXA7LDw6Y5bVuL3siVgX0j/P6JSRTR5RZKhn9dPcFQgdVQp8gCgB3/+w
	 fsSIh20EnwlEVUXKuZKKmzvfQ33n3dS3+FZOiAu8j6x8wt0XPSk2b/fzuswUc+AZs0fdj
	 X0faBnhMtRxnaWvCJApud16I3EdN0JsXCyy6hIvwBRdNpk+KFUkpvGsnHimSGXKr/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLV1UhGh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AFF6606A332;
	Wed, 16 Dec 2026 10:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PLV1UhGh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 458D61F00936;
	Wed, 16 Dec 2026 10:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416903;
	bh=7hggIQ9dfEF0dJ//DUnURG9iEKDGmozXn4JgNSLBGdU=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PLV1UhGhRlJaJJ23JKchf7jYYfm6RfOnIlNup2fUAS6mqE8wGEl8AzRa+kL7L4IZG
	 Gi4nmvWIfhkfz/7gIiPH6VuVtHjyWHMjKUuWFGsz7TsnVeYCjMjUePC5vLUk9UBfK7
	 dQdqV1nqmFMg/FmoNNI2J+36tcbPa6fgOSmTxhcehoqbdJdI7n2ek8pGIhU81I6ue1
	 8YRJoTTtHyP66olPpCQWTpHvGz+D+SNeD+p7JzjkG5m2PAufN4IRVXqODhJv/TqENA
	 WGIVjMhtFf45ZBkBKZYua4sJsIrkGUGgntAy3qcqiSVn0zpFrXsqTL/M/lF5jrZFr0
	 DWWZFI+/zxRGg==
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
Subject: Re: [PATCH 2/2] scsi: ufs: qcom: Power down UFS during system
 suspend on Camano
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Bart Van Assche <bvanassche@acm.org>, 
 Bean Huo <beanhuo@micron.com>, Stanley Jhu <stanleyjhu@google.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-scsi@vger.kernel.org, devicetree@vger.kernel.org, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261214-camano-ufs-v1-2-aed11c84f7ec@inferno0230.in>
References: <20261214-camano-ufs-v1-0-aed11c84f7ec@inferno0230.in>
 <20261214-camano-ufs-v1-2-aed11c84f7ec@inferno0230.in>
Date: Wed, 16 Dec 2026 11:28:19 +0100
Message-Id: <179741689972.18224.1713508800300043010.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-14 07:38 +0000, Aditya Choudhury wrote:
> On Camano the UFS PHY GDSC is turned off on every system suspend and the
> PHY loses its register state, so exiting hibern8 on resume fails:
> 
> ufshcd-qcom 1d84000.ufshc: pwr ctrl cmd 0x18 with (MIBattribute 0x0, mode 0x0) failed, host upmcrs:0x5
> ufshcd-qcom 1d84000.ufshc: ufshcd_uic_hibern8_exit: hibern8 exit failed. ret = 5
> ufshcd-qcom 1d84000.ufshc: __ufshcd_wl_resume: hibern8 exit failed 5
> 
> Use the Milos driver data, which sets no_phy_retention, so the controller
> and device are powered down during system suspend and the link is brought
> up again on resume.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---
>  drivers/ufs/host/ufs-qcom.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/ufs/host/ufs-qcom.c b/drivers/ufs/host/ufs-qcom.c
> index 6afb8498b8c2..5fa21c247b94 100644
> --- a/drivers/ufs/host/ufs-qcom.c
> +++ b/drivers/ufs/host/ufs-qcom.c
> @@ -3059,6 +3059,7 @@ static const struct ufs_qcom_drvdata ufs_qcom_sa8255p_drvdata = {
>  
>  static const struct of_device_id ufs_qcom_of_match[] __maybe_unused = {
>  	{ .compatible = "qcom,ufshc" },
> +	{ .compatible = "qcom,camano-ufshc", .data = &ufs_qcom_milos_drvdata },

Heh, wait, your binding said it is not compatible with Milos. Confusing.
Please write appropriate commit msgs for bindings patches explaining why
something is or is not compatible. Writing bindings is very explicit
about this.

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
