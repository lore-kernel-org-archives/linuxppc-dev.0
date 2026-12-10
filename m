Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50086606A31D
	for <linuxppc-dev@archiver.kernel.org>; Thu, 10 Dec 2026 12:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIEHGUmN
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jlWxv0hBvz30V4;
	Thu, 10 Dec 2026 23:20:35 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796905235;
	cv=none; b=PCFSjfYLvWv5D2LFVdZu/uBso2kXHuUnB9evuEDFnbsz0cy6KRkiz9nJnnttm2+qq7MfzHdsVFmkFEXuHexJSFjtck0S7loeEoj/xH/g4Ffzez4GwOZJUaZUEx9I0UnsWJDo/FDbKuTnHFAli2BXSk5o/ggvg2VAZB01RuV6R0VtQtG9LLPf79wBKJSbmAqHcFtnxjc+lKauDF5ebMHEKnVLbevjqgLbXBrIaqINxSYvHzRUyaOzQ4gEQ/rUeJe/o+SIT1kwfF8TfAKuWlDkLxz545o/D7E4zhvYeuRCIQSjdDU3wcFBhijmJX+jL3IQfDHd4Yl31pYNE92EYJsCmA==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796905235; c=relaxed/relaxed;
	bh=ZfNvztSNpLX6ZwXzBszwCKRrspJuR4PsS+y8968kkyg=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=BJt7uwcE5G+lZOZYckfb2MOFDHuV0wqIxB33828Q+o6hDvLIm5v2lHqpAs1z9veQlcDrAQr546lBOjlo4J7PGnuYA0V/5WKc9FLsUIy0oBhlSU6zaGn2k7hLxYmwTm1gdX8iK/SDbLjdYhR13664ktjqzVLnhiRQ/3E0M6fV2qlithDn8ryqpp941jW5rMp/8rI3I2KQignh5TMV2MMh7J4Ajn3/s7GYgEBItcT6v40NE7VknTAh2sbQmcR7p72aWzf2wd2h53vpaSAQsE1sZUZn8eme/ke65oYmkRp1eCyZ8bFxY/upjrCs+66LTyHXxtZRYHLxEhQ6d0l2Uw0jcw==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIEHGUmN; dkim-atps=neutral; spf=pass (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIEHGUmN;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org; envelope-from=blum@kernel.org; receiver=lists.ozlabs.org)
Received: from tor.source.kernel.org (tor.source.kernel.org [IPv6:2600:3c04:e001:324:0:1991:8:25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jlWxt31bZz2yhY
	for <linuxppc-dev@lists.ozlabs.org>; Thu, 10 Dec 2026 23:20:34 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3B05E627D6;
	Thu, 10 Dec 2026 12:20:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEA961F00936;
	Thu, 10 Dec 2026 12:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905231;
	bh=ZfNvztSNpLX6ZwXzBszwCKRrspJuR4PsS+y8968kkyg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oIEHGUmNrsl/89cPz8olIBAl7DCX8Yrlc4XMO+Qsd+rZnfFT7kMXssFWB/xbmwLu7
	 bX1ydTbRxVaVWrfztmpL4ypv6AnTnYdrruuixyPgcE++hn+bZpTxI7QwOBKDNzRiVE
	 LS1B0J5dBTe3QfAqT7I+442ZAWP0safqB4yJ1m3O3PJOMg+hBrXp/YNEbodZp5caJo
	 xHdgW9eDSt1mIVXyzjzKTcXocDSV8ny0xOW4i0oexcN6q7mZ9AEzES41Rn4xjLFpX9
	 29nDx4cOAcK9wfydL8ENmJT3WlinipSSziwI/tMYrSIcMd5Ylcj66f242QTJflx7a3
	 LiC2MayS7kxng==
Date: Thu, 10 Dec 2026 13:20:27 +0100
From: Thorsten Blum <blum@kernel.org>
To: =?iso-8859-1?Q?Ren=E9?= Rebe <rene@exactco.de>
Cc: linuxppc-dev@lists.ozlabs.org,
	Ben Herrenschmidt <benh@kernel.crashing.org>
Subject: Re: [PATCH] fix windfarm_rm31 for RackMac logging
Message-ID: <axqZC6NqH_H8yftT@kernel.org>
References: <20251114.174714.1260401393063615514.rene@exactco.de>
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
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20251114.174714.1260401393063615514.rene@exactco.de>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi René,

On Fri, Nov 14, 2025 at 05:47:14PM +0100, René Rebe wrote:
> Log server, not desktop G5 for RackMac windfarm.
> 
> Signed-off-by: René Rebe <rene@exactco.de>

LGTM

Reviewed-by: Thorsten Blum <blum@kernel.org>

Please resend this with the prefix "macintosh: windfarm_rm31:" and use
git format-patch as the diff seems to be in a different format.

Thanks,
Thorsten

