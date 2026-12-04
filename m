Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBF3606A322
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 23:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOvpBcRM
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh6rp234qz2yQJ;
	Sat, 05 Dec 2026 10:19:22 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796426362;
	cv=none; b=FJw81GrMS/dnzZhqNtCEgVCTr3VURTOaZajxaYl7UgN9j5qp+OCqdvEDm753wIS4S/DYy/dtZCPo7ZjFhoDM/J6NXhBVfgY25z+f7NdCOeombzVobgM8VaHetNNazgnxlwuEP5Yk7VTuUGWr+10/Q0KpIp0fRwKODa7hqWAFCh2CNkjzki4eQhCPxMNmfqKrpkbYoL+kv3CECKSSLeigxzgRJdKjNdfGMn/f8rc8Nr4CMLxLS096JcQMY+ZZjmirf0+Nth0g7UFqOZG1Sk+Hxy2ayyViVlRlWkLGxcuhH/eOj/C23Khu7HIxfFeqVjFClHNLNdaibbdKb4XoHmlvZw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796426362; c=relaxed/relaxed;
	bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
	h=Mime-Version:Content-Type:Date:Message-Id:Cc:Subject:From:To:
	 References:In-Reply-To; b=WObbbbC1kCTxod9GBw1Ej7p9dMcT/gYiySfJeljxVWaxpWAcBHojWHK6UhTgS7kJxBYG7T3xdIC2p8pO1i9rGu0NrJcds1bfVlkeA4zt4i7Fp8Ynl/PkEkkLAzLAe3STgw7N6Eo2PbYZKWWJ9ag+REQjHwCr5RtmstlEmR1DUybqBdc7OiHSnHD5hrtXtLBN7TrTEnlbr1Pgti/FXV4e9NhxsHjp+aTOP08XXPxV1MiVnA/52LcOIHyZNCvuAeLPMI4bl6xVgc4tvpQvFQYSIukU7MjZmcC870KkFoNMNKeGOs8D+phGXd779XzPfR4pwy/oESdk2sr0HhxI1ipQJA==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOvpBcRM; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=MOvpBcRM;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org)
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com [IPv6:2607:f8b0:4864:20::631])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh6rn02gRz2xKQ
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 10:19:20 +1100 (AEDT)
Received: by mail-pl1-x631.google.com with SMTP id d9443c01a7336-2f0621eec70so11243615ad.2
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:19:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426358; x=1797031158; darn=lists.ozlabs.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=MOvpBcRM7n8iBTnFO0ddxPiCS26eWrcwX9ukhk/s1I9zyaC5p/sSehF29Ur7TL1xRt
         Dk2e4nPKpdNVZBWLTCOjg9XVznZgdDZG8VZZVk655Jse+HnvvH2e/j8+exHrK2Lde2nt
         9Qvvi8JJ7C8Skqx6ciphIrXMPsr/fQjFEA6RlBYYJWIE6Zuyqlfg8YUscxntS87VIFdM
         /MofwPhQN/t9AEZn4Mheb+dFZiYvLBPUsQLnMEUquQYyrw8+varqX6+fFS8uML3zGUPX
         eoPoITjulEleofNr98ry5vu3oxn/kdsd/MY3i9zi0pT1CarXSF77Te070d3p+C5bibQq
         1yTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426358; x=1797031158;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BU9jcQblcKB2wLI25o/UXrd5D8l9ELFkIu4EJD24G3A=;
        b=0njRM0r4HKPcQueOp3eTCy0cX2RvKkJTKU7I12b7NSW2jOCmA+gzR9qUaegUHD98cH
         sGt7Ntjw+ep+QiGvVVVOrLHtlYYxUq0EAOUUnDj482tFQ3ze5Axti+KwHMgmCPf0fmAi
         bLxkmSaKBhE0oGt8vKUHYYaWhORZWkZfsyf6StZlyfs09l30p9WLPpKhLBsi3J6GoTPb
         oHLMyZhkUtZ9dhtL4YSvQSWxbw23+3yb4cBoJ9I2IIUrIvJHl+JzqZxqn32COFabC8qY
         r8U2FbiaJzkHrt3icS56XNDZUkj0o1VQZsddpQgERECPGoChzIspNl0XzhIorfBVm5UE
         4pHg==
X-Forwarded-Encrypted: i=1; AL+hErGi25CKKVN+A7AYcBWVBrAXUYHxlw9btSf4/B1EI/0j4UDcR3IrFDXw0Ccuj7947JYr9x6A3B1xwq+YpCk=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uHdhEcmu3LfSKXEcM2Ak+QX86xR+f4ThjDkFyKyZem8uA9yCJRR
	tEazj6XZTxaavoagjydHtEzNjA+qALWFLG3sx2BERgbt5jt9DQxrlnidIcWit/mkSA==
X-Gm-Gg: AZFdTZdCzqfNLzG5byPXwE0oECJwRLMAilnKFXNq6Gg0+G8o9DMLbVx4anBoesd00q2
	TvrzsvMrpjilvGuShPJ2Iq50x7dF7W0PfuO6CUH7hXOZ2XFpiLeMWkBbhvOU/LfMFL+J2gH0h08
	Ap1NPUS7FKs9HQ6JP56XDisfEisW8Vq09JECZBz9xtRd0DQkIk8CorqvQ4jGqRvMgBAo7GwqQ+9
	DEVYRKBByBl2eNOyX/oB2lU8zfT9yKwQhHB9hc2WpC1XIpZFoXxQauLCkQ2R2HRSKEn7DevxDS8
	/DSuyyqF26LX4pePY10RY9+N/5uGPhk6MlqJBMsaHaoRX/GnYnDv9GvfeSeahnIBO752NVibMRZ
	59m8gDazoUIOSixaD9fBUZJHVhVutnJ6uJRGt5bChUmtRNH0eeUY4+hn+vdt9r4cVwnbuB1CygX
	VXn6gRx4jRjUIrB7F2fjD+9H6v5dWYdfoHBJhbxAaIf2b7kjBJl/F8QrZDDjwvGoQDxAXu3IFyi
	ip0yQGwni+M8LsdIhis0Y3BkrN5eyCR3HksMn2UBAxQt3FrKHT5EUR3JZZ5EOADhvkdjRQGPJ8N
	K+K/FGJ07CEvH6DZtyj92TF29W3e0bDsIBgbX0BRdkPjw+EZURXnG4iHI/7HEWdr
X-Received: by 2002:a17:903:9cf:b0:2ef:dc24:c71f with SMTP id d9443c01a7336-2f1ba22acfcmr32820355ad.56.1796426357407;
        Fri, 04 Dec 2026 15:19:17 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm19387825ad.46.2026.12.04.15.19.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:19:16 -0800 (PST)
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
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 15:19:16 -0800
Message-Id: <DNCBZV1ZN5K6.1MC04V06PFBJV@google.com>
Cc: <kexec@lists.infradead.org>, <linux-doc@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-mm@kvack.org>,
 <linux-pci@vger.kernel.org>, <linuxppc-dev@lists.ozlabs.org>, "Alexander
 Graf" <graf@amazon.com>, "Alex Williamson" <alex@shazbot.org>, "Bjorn
 Helgaas" <bhelgaas@google.com>, "Jason Gunthorpe" <jgg@nvidia.com>,
 "Jonathan Corbet" <corbet@lwn.net>, "Josh Hilke" <jrhilke@google.com>,
 "Mahesh J Salgaonkar" <mahesh@linux.ibm.com>, "Mike Rapoport"
 <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>, "Pasha Tatashin"
 <pasha.tatashin@soleen.com>, "Pratyush Yadav" <pratyush@kernel.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Samiullah Khawaja" <skhawaja@google.com>,
 "Shuah Khan" <skhan@linuxfoundation.org>, "Vipin Sharma"
 <vipinsh@google.com>
Subject: Re: [PATCH v2 02/17] PCI: Add an offset-indexed store for saved
 capability registers
From: "David Matlack" <dmatlack@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axKvTxQBpof4aS5u@wunner.de>
In-Reply-To: <axKvTxQBpof4aS5u@wunner.de>
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 4:17 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> Embed the bitmap in struct pci_dev rather than allocating it. Every
>> device needs one during enumeration, so allocating it separately saves
>> nothing and only adds a failure path that every caller has to tolerate.
>> The values remain the one allocation, since their number is not known
>> until enumeration is complete.
>
> Pardon for being dense, but I don't understand the last sentence
> in that paragraph at all.

Oof, that sentence is terrible :)

I meant to say that the memory that holds the saved capability register
values in the store is still dynamically allocated, since the amount of
memory needed isn't known until pci_init_capabilities().

>> +++ b/include/linux/pci.h
>> @@ -334,6 +334,35 @@ struct pci_vpd {
>>  	u8		cap;
>>  };
>> =20
>> +/*
>> + * Reservations are tracked for the largest configuration space a devic=
e can
>> + * have, since quirks can still change pci_dev.cfg_size after the devic=
e has
>> + * been enumerated.
>> + */
>> +#define PCI_CFG_SPACE_EXP_DWORDS	(PCI_CFG_SPACE_EXP_SIZE / sizeof(u32))
> [...]
>> +	unsigned long	dword_map[BITS_TO_LONGS(PCI_CFG_SPACE_EXP_DWORDS)];
>> +};
>> +
>>  struct irq_affinity;
>>  struct pcie_bwctrl_data;
>>  struct pcie_link_state;
>> @@ -521,6 +550,7 @@ struct pci_dev {
>>  	spinlock_t	pcie_cap_lock;		/* Protects RMW ops in capability accessors=
 */
>>  	u32		saved_config_space[16]; /* Config space saved at suspend time */
>>  	struct hlist_head saved_cap_space;
>> +	struct pci_saved_caps saved_caps; /* Saved capability registers */
>
> A few thoughts:
>
> * The first 64 bytes of config space (the Type 0 or Type 1 Configuration
>   Space Header) are already stored in saved_config_space[].
>   Yet saved_caps allocates bits for those dwords.  It would be nice
>   to replace saved_config_space[] with the new store for consistency
>   and to avoid wasting those bits in saved_caps.

Agreed, I'll do that in v3. And I'll keep it embedded so that it's
guaranteed to exist like today.

Since the store will no longer hold only capability registers, I'll also
rename it, e.g.  to struct pci_saved_config and saved-config.c.

> * Conventional PCI and PCI-X Mode 1 devices only have 256 bytes of
>   config space.  Can we somehow avoid allocating the extra
>   (4096 - 256) / 4 =3D 960 bits =3D 120 bytes?  Or do you think that's
>   not worth it?  If you think it's not worth it, maybe document that
>   design decision in the commit message?

Yes, I think we can. Looking at it again, the comment above is wrong:
the quirks that change cfg_size are all early or header fixups, which run
before pci_init_capabilities(). So in v3 I'll allocate the bitmap there,
sized by cfg_size, instead of embedding it in struct pci_dev. If the
allocation fails, the device just ends up with no saved capability
state, the same as when allocating the values fails today, and the
header is still saved since it stays embedded.

