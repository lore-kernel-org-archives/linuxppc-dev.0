Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EB9606A31D
	for <linuxppc-dev@archiver.kernel.org>; Tue,  8 Dec 2026 13:16:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVklcooG
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jkKH84pFhz2ySS;
	Wed, 09 Dec 2026 00:16:20 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.105.4.254
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796735780;
	cv=none; b=AqOJddrLT5RxXCyQESWnp7v4ZIj6GRmqZ8zXApYgXgyWgeg8VfA7sHbe8cGSSk4yJCfK4vtp83vzG+bulu5huFWssSFXVwP33yrULOyA5iuZh5CgIjR9p0nycYMPGhpq3VXHtJaBuwSQPkhC77LYJYfWQ6Ts86alxfL63cA/Y+/lamr4Y7jrc3HsmLuEREjNSJYqDgcUZeDtDTx8tNJJrfbXu2B+kOhV6p+/QsitfoNMy3rHHFRIfxKgdcjMQ8PaLDLv29rIhGaLQTAyA4007uLy2v3lDAmVr1aU+0dt9JvGjHDXpzD8gbPfASdl3c4KSaf3QnearNw7U08RPKzxoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796735780; c=relaxed/relaxed;
	bh=7I0V+4FKwNct6DpTDsjxD1hccYM7+PN6sJOG6eJqc5s=;
	h=MIME-Version:Content-Type:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id; b=DVqnB26ZjDcWXQFXUSR6ciZyfqEfu1+WFdmbJvcZUOYk0pocVOmB4qWluNhT45mKfJxe0QPFWnReo7jqjfDPHFUX4c1UgFQ7e1AaYHwgiuNSKYFj99lPoTh7RnrFP2tLGFgXImtav+up/1JhSOVaPtvY6rcfi5MGumFwGAd0WfV+qK3sJrQOLi60PaJoapqtuVibu1SOF1XW1FbGSOKXZL+FuvOuMPSDMWeLPMwis8AheowB8rk1xe3uYs0WNahiTKsT1+9TOreMD4pPRbwdz7PvLLRSIIWcOoNww5z1EeRI5jlqbY6FxO5O0ltXw8w7Su3V09tZGsQnWFnwOWwwhA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVklcooG; dkim-atps=neutral; spf=pass (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QVklcooG;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.105.4.254; helo=tor.source.kernel.org; envelope-from=broonie@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jkKH74hgyz2ySN
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 09 Dec 2026 00:16:19 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 62A0A60CE3;
	Tue,  8 Dec 2026 13:16:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B9711F0092B;
	Tue,  8 Dec 2026 13:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796735776;
	bh=7I0V+4FKwNct6DpTDsjxD1hccYM7+PN6sJOG6eJqc5s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=QVklcooGZfzc2SKx07P8ee3/1wLC2IVqdPACYyQSpnhkPLiQPH4lBMKbPfFm1OKBl
	 6c7IHH5gAwQcevRwz8wOnF5l1K7e8NKpEoAUyZjAjMlcaCGu8yrXGzSLJ+aEhyq0Ms
	 q23p6Fqlmk/T1lHf9rbeO4WBUVh9DbpIs4WJhJ8lD+orz0CNwwL93JWhjP3x6qaZId
	 Q+tr6vw/Lpgzvc85slu/8RdGykYsIjo1YJgHN8P06khqLPdHvl9e8Ssq1pF+kYyluB
	 ihD4xuIuvH1YakC464ybsY9hiKRSK9k4FeplQn8GD+GEeHlN36CwgcG6v5z30JwgZR
	 oJLuHOLEdqe/w==
X-Mailing-List: linuxppc-dev@lists.ozlabs.org
List-Id: <linuxppc-dev.lists.ozlabs.org>
List-Help: <mailto:linuxppc-dev+help@lists.ozlabs.org>
List-Owner: <mailto:linuxppc-dev+owner@lists.ozlabs.org>
List-Post: <mailto:linuxppc-dev@lists.ozlabs.org>
List-Archive: <https://lore.kernel.org/linuxppc-dev/>,
  <https://lists.ozlabs.org/pipermail/linuxppc-dev/>
List-Subscribe: <mailto:linuxppc-dev+subscribe@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-digest@lists.ozlabs.org>,
  <mailto:linuxppc-dev+subscribe-nomail@lists.ozlabs.org>
Precedence: list
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 6/6] ASoC: fsl_micfil: Check regmap_read() return
 value in IRQ handlers
From: Mark Brown <broonie@kernel.org>
To: phucduc.bui@gmail.com
Cc: Mark Brown <broonie@kernel.org>, Shengjiu Wang <shengjiu.wang@nxp.com>, 
 Xiubo Li <Xiubo.Lee@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, 
 Shengjiu Wang <shengjiu.wang@gmail.com>, Fabio Estevam <festevam@gmail.com>, 
 Nicolin Chen <nicoleotsuka@gmail.com>, Viorel Suman <viorel.suman@nxp.com>, 
 Chancel Liu <chancel.liu@nxp.com>, linux-sound@vger.kernel.org, 
 linuxppc-dev@lists.ozlabs.org
In-Reply-To: <20261208111208.58926-7-phucduc.bui@gmail.com>
References: <20261208111208.58926-1-phucduc.bui@gmail.com>
 <20261208111208.58926-7-phucduc.bui@gmail.com>
Date: Tue, 08 Dec 2026 13:16:10 +0000
Message-Id: <179673577059.6344.4425470136811015300.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1319; i=broonie@kernel.org;
 h=from:subject:message-id; bh=+6+TuXIvls0dYqeaSHmlEHMbXoPZ+lFjiwUM9/ukUn0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIlmKX13zQeZY6weD9Hiv+peM7p13ubWwxnf7+SZ3ha+
 AjzgncHOkpZGMS4GGTFFFnisrhf1pe8XsN3cGEbzBxWJpAhDFycAjCRsCRGhmXHM16/Umle/6Uu
 q05r/vRppmVHvi1TeJEgfv9UfYLpq2sM/+tz6v5uu8deZ3dw/8tz3esKZ/189/fDhr3ME/2/tNU
 qhvEAAA==
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The IRQs are shared, so the MICFIL interrupt handlers may run
> while the device is runtime suspended. The regmap is then in
> cache-only mode, so regmap_read() may fail and the status
> register values are used uninitialized.
> 
> Check the return value of regmap_read() and return IRQ_NONE
> on failure.

> -	regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_FIFO_STAT, &fifo_stat_reg))
> +		return IRQ_NONE;
>  	regmap_write_bits(micfil->regmap, REG_MICFIL_FIFO_STAT,
>  			  fifo_stat_reg, fifo_stat_reg);
>  
> -	regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg);
> +	if (regmap_read(micfil->regmap, REG_MICFIL_OUT_STAT, &out_stat_reg))
> +		return IRQ_NONE;

At this point we've started acknowledging interrupts in the hardware so
IRQ_NONE might not be appropriate, and if something suddenly causes the
regmap to transition to cache only in the middle of the interrupt
handler that seems like an issue that needs some more careful
consideration.  Note also that we're not checking the writes we're using
to acknowledge the interrupts which 

I think you need to hold a runtime PM reference over the interrupt
handler, anything else is liable to get too complicated.

-- 
Mark Brown <broonie@kernel.org>

