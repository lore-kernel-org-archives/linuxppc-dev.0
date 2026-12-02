Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7CC6606A33D
	for <linuxppc-dev@archiver.kernel.org>; Wed,  2 Dec 2026 07:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZxZtzf0
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jfTLR6NjPz2xlq;
	Wed, 02 Dec 2026 18:05:51 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796195151;
	cv=none; b=jf/Hg1JsU3fFTMHdvkI0UjsrXlzu/7kmluO2KR5Mh+VVCDDkixRzqJIa7PXnJKP63VhIw6pceKkS+vcTCGsBhrhOsgEfmEGM3sDV2TI5NXPbjkdPKEYqjwsn2KxjHO7FgCzdKVfEkL2bcT/8jMbvk1YdbuDvTDwV0n3S4PkN6lJv4RQ5sF7y23feJ08gO8bpR6zQlnYK+T1IITo/zs7kZp3QRquFlWawgUkgbBW/MhUDSDRlmijLhrhBKCXvf8ugLCCAEJRxZaDkPYbbICYYYtdbqz6/19MD6uHgsNZpISC0JjD3L/oeHB13nC2nBPfT+H34aIm9yav7cNQrPGv31w==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796195151; c=relaxed/relaxed;
	bh=QqtUFpavqdpkDr0uNWppEREbVnXyeFDG48C6I3SFfhY=;
	h=Message-ID:Date:MIME-Version:Subject:To:Cc:References:From:
	 In-Reply-To:Content-Type; b=fJCJZ+6Acu6t6+0GVskPWV+mO5Vl2oBZx3DNGFQTYl6umk/LnMspwMtLk3urAKGjgoP9NRZ4ArHFr/mAnnLCIzNGCcpawQfLSHj1atM63gHC5wGwTt5x65cTkRwcb8BloiHJfek0WxE5zdp68YtMPvX0yQ3oE6ApP7Rtq6f8yuorboMJ0IeHwBDsNrD/mM8ocCjmTS3cOYhd4ejW9TgCTohJLgjTnV3yG2umCW7H+/BW8dBvjyAqq8xVOceGSlrJNd+C3pDfJh1CbUgthS3MuOg4PugHEzjFb9miPP9/Uebo0P+Pz9pVYTf/wr94A+4nm5fejOwNK04BwHJgS7cu+Q==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZxZtzf0; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=dlemoal@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZxZtzf0;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=dlemoal@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jfTLQ5YBTz2xlP
	for <linuxppc-dev@lists.ozlabs.org>; Wed, 02 Dec 2026 18:05:50 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 497FC42205;
	Wed,  2 Dec 2026 07:05:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F44E1F000C1;
	Wed,  2 Dec 2026 07:05:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195147;
	bh=QqtUFpavqdpkDr0uNWppEREbVnXyeFDG48C6I3SFfhY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=RZxZtzf0h5AUoR5lxvbgzAQWrhDyGTae+nC/RcQwZ02LrVjqBz5KyJFgCytz5zXso
	 Ybe8t0d/TfJenP7Vj4OeKWv+f2Lby6+ZS0mJCK+N/5rMGS3fCxbt83rn5BkNiZYHtl
	 Z4ydtL8S4+XhsnrX3AP6DF5jt7lw69sWxgYH8VfswylGW/IYd2BekwmIwTxZl7IQZy
	 qFpa/MVgSguPncTmq9hVcQjCLEKave63HQuMOmL47auik2n4j25ROgRNapZus9mrs9
	 U8Y0EzU9ebWewhS+ms4VAM6zu2L41lf94QZL0blOZgKvg0C9SRsR1zbbTx2QynU7MJ
	 cMSASfUPga86w==
Message-ID: <fe28bc08-5241-4107-9e9f-9b0a5ffced97@kernel.org>
Date: Wed, 2 Dec 2026 16:05:44 +0900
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
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ata: pata_macio: Do not disable the PCI device on suspend
To: arina.kharlamova@mbzuai.ac.ae, Niklas Cassel <cassel@kernel.org>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
 Bjorn Helgaas <bhelgaas@google.com>, Philipp Stanner <phasta@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org,
 Weidong Wang <weidongw@illinois.edu>, linux-pci@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org
References: <20261201-s2p-d104-v1-1-df4a9ef2b79d@mbzuai.ac.ae>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261201-s2p-d104-v1-1-df4a9ef2b79d@mbzuai.ac.ae>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 04:17, Arina Kharlamova via B4 Relay wrote:
> From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> 
> pata_macio_suspend() disables the PCI device with pci_disable_device(),
> and pata_macio_reset_hw() enables it again on resume with
> pcim_enable_device(). Since commit f748a07a0b64 ("PCI: Remove legacy
> pcim_release()") every pcim_enable_device() call adds a
> pcim_disable_device() devres action, so each suspend and resume leaves
> one more action behind. On unbind they all run, and every one after
> the first warns about disabling an already disabled device.
> 
> The device is enabled with pcim_enable_device() in probe and stays
> managed until unbind, so the driver should not disable and enable it by
> hand. On suspend, clear only the bus master bit, which is all that
> pci_disable_device() did on this hardware, and set it again on resume
> without enabling the device.
> 
> Fixes: f748a07a0b64 ("PCI: Remove legacy pcim_release()")
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

This needs testing.

-- 
Damien Le Moal
Western Digital Research

