Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6677B60A260D
	for <linuxppc-dev@archiver.kernel.org>; Mon, 30 Nov 2026 10:18:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPlXWm0F
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jdKj36hF7z2xyB;
	Mon, 30 Nov 2026 21:17:59 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip=172.234.252.31
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796033879;
	cv=none; b=WMAoVMfYhz49g/CylHZHtAVWsmc2yBD4Nat9OqVT9/6woLLYDBdoOtqh1/SqtAakRENOsXD5D2EsklW7Q/b3Vz6tiPDc8Gr6ysC/+lgQqUxjcf//xeFY/NcJsMXsDif4AbamJeMBZHrOxAtL9sgyGiPY1lO9eKce1NcABbAY3Cw/h4Ck4kpFn5pEsMGwdIbq1Nu47CeGoA+wgYhIjLxHwSiPn1l7B/OtYLjIwnigS0XIeg75nOr7U+KspOEfSfImSmWp5m/T1alzyE0rs5Q9Nuc/W0gUkxEpxBRlfBa6j1Kj9AWpWOPrtC3EqfUBB1hY7upec5bIk0W9NbNNYvi58g==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796033879; c=relaxed/relaxed;
	bh=B7LwKrI/apothEnv/ygFz0/Tv4pIIOQifqWK8E1N5K8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To; b=fu/3BeB0wmzAvkUy2GrEX4P9VIxZ/jLBl7bCaaNLUGuIXRzramWE4TLYW53cXu7AnvfLlIqVnz6nHCnEACBGG1y6mojYlBRR2dewvSAvD5q4Xfna/Drz7IKZnISCUtbS+A0XfGQtGzb/vlQ4+qPUrMMPdxkceQmApktyAL00RC/2kD5cBhoh3Z7QOFg3CTXur86RJGmpuy3he2thhZ5R2z9L3AGdNbLYOnm8yCN9S/czM/Iz6X0GvOcJxk1HBSyOyOJWkGmWy3hSzmaatlTgLqUGEbsePzybzl8KP8mPodFOSGWg9pLNNdCUrOBf5eqzaqLZSYWQQI+9CKSaPtUL0w==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org; dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPlXWm0F; dkim-atps=neutral; spf=pass (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=johan@kernel.org; receiver=lists.ozlabs.org) smtp.mailfrom=kernel.org
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=quarantine dis=none) header.from=kernel.org
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mPlXWm0F;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=kernel.org (client-ip=172.234.252.31; helo=sea.source.kernel.org; envelope-from=johan@kernel.org; receiver=lists.ozlabs.org)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jdKj26Mc7z2xNC
	for <linuxppc-dev@lists.ozlabs.org>; Mon, 30 Nov 2026 21:17:58 +1100 (AEDT)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7AF0A405FF;
	Mon, 30 Nov 2026 10:17:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FBC11F00898;
	Mon, 30 Nov 2026 10:17:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796033876;
	bh=B7LwKrI/apothEnv/ygFz0/Tv4pIIOQifqWK8E1N5K8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mPlXWm0FUS6bMPD6mysriMbUwP+ElZdnwuAgY6HUN5munvr5+lQXbCzWa1ki5kayv
	 wXFnDmiziWMZ+BTuvHSFgOrJyuF4oP2D7n6KyvcK8GezW6HPMc6LsjajknUhFE5ZBI
	 NZvJ3+TELyi7+NUC4sa0eOImPCCwdsW/IHpRLkqJu8rE7lOETGBhLMKKpp9QeudUdy
	 eHHofWol1qARXVHZquMd8H/QKRbImbCQ61d9OiwiJt+fmVaqmMFKJj0fMBXgSCRUOX
	 S+MuPwoVsDVrr5E9kFgcj+5T2nLl/aiFc3Wbb7mUPwCYMO678mg7r/f/0BkEHe0UWZ
	 u+7ggFDsEOD4A==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xXySH-00000003Plm-2HyC;
	Mon, 30 Nov 2026 11:17:53 +0100
Date: Mon, 30 Nov 2026 11:17:53 +0100
From: Johan Hovold <johan@kernel.org>
To: Manuel Naranjo <naranjo.manuel@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>, linux-usb@vger.kernel.org,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linux-mips@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 0/2] Remove obsolete AIRcable USB serial driver
Message-ID: <aw1NUZlvl3cQdsfJ@hovoldconsulting.com>
References: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129100353.3055950-1-naranjo.manuel@gmail.com>
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 11:03:51AM +0100, Manuel Naranjo wrote:
> As the original author of the aircable USB serial driver, I'd like to
> remove it from the kernel. The AIRcable USB Bluetooth dongle hardware
> was last sold over 20 years ago and is no longer available or testable.

Why do you want to do this? And how do you know that no one still has
this device and uses it?

After the driver was rewritten to reuse the common implementation in
2010 there is not much driver specific code left so I don't see any
reason why we would drop it now.

Johan

