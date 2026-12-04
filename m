Received: from lists.ozlabs.org (lists.ozlabs.org [112.213.38.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAAC606A32C
	for <linuxppc-dev@archiver.kernel.org>; Fri,  4 Dec 2026 23:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UkVKihw6
Received: from boromir.ozlabs.org (localhost [127.0.0.1])
	by lists.ozlabs.org (Postfix) with ESMTP id 4jh6wp5y8Pz2yLY;
	Sat, 05 Dec 2026 10:22:50 +1100 (AEDT)
Authentication-Results: lists.ozlabs.org; arc=none smtp.remote-ip="2607:f8b0:4864:20::432"
ARC-Seal: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707; t=1796426570;
	cv=none; b=A/xCo3UQkChPWmiyTfr7Jj7T0y520LgMSHrcm5L4ldU4EjrLhCOI7dOIS8FryBTIvCRU7pGfTmwwsuIZVf920sjGMP7u+lr95cGJ/dn+SML7mVLPL17nKLegjNH2PhIIQQKG2cAKtb6/2UW/xga34Xfrb0xvxTMGNKzIbBkTCHAqm0waVbyYNgS2AnbcJ7bjK14dGK19gHxfJ3E+inda91g9Q5BShEXBiIeimFIke8nVghIYSMCRU5zBbx7HY+s9UhLVuKnTPOEv8phCNtkrdL7dPgZHCSnf8T/RPmPHYStUwYiLx/ZQgCw7+T37wHBvIfpvkJIx7vhVdsmEUuRqNw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=lists.ozlabs.org; s=201707;
	t=1796426570; c=relaxed/relaxed;
	bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
	h=Mime-Version:Content-Type:Date:Message-Id:To:Cc:Subject:From:
	 References:In-Reply-To; b=VW7pSeVwCn/HyafyNwhFoXPIRlgkbJyOcl0JU+LB88iOH2euIsT5JXCd0O3FEMPJaysKhxqQhl/1/O+VxS3lIC/VpkfphS1y42cdY+zn/wjFws75RuyLKjE90YO/u6rlS8QEL+jFwzbt1scoBuO/S9HiOG7Yt2inhQ+j20rId+i4PSL2QPbViGChwAYix33WiucuVCQad6gXjYjHU3BvkkdKzlewYzqKkkWbS+yNtW1Y00lnDjMPqLwKi2k2zs2+y7tWuipBiOla7nfR3YO0JDo1KCN1G8fhEdIofDzEBkraBgR94qqs047143w8x7Lt4E9RutzGB/BetplNTS+9GQ==
ARC-Authentication-Results: i=1; lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com; dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UkVKihw6; dkim-atps=neutral; spf=pass (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org) smtp.mailfrom=google.com
Authentication-Results: lists.ozlabs.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: lists.ozlabs.org;
	dkim=pass (2048-bit key; unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UkVKihw6;
	dkim-atps=neutral
Authentication-Results: lists.ozlabs.org; spf=pass (sender SPF authorized) smtp.mailfrom=google.com (client-ip=2607:f8b0:4864:20::432; helo=mail-pf1-x432.google.com; envelope-from=dmatlack@google.com; receiver=lists.ozlabs.org)
Received: from mail-pf1-x432.google.com (mail-pf1-x432.google.com [IPv6:2607:f8b0:4864:20::432])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by lists.ozlabs.org (Postfix) with ESMTPS id 4jh6wp01NYz2yHD
	for <linuxppc-dev@lists.ozlabs.org>; Sat, 05 Dec 2026 10:22:49 +1100 (AEDT)
Received: by mail-pf1-x432.google.com with SMTP id d2e1a72fcca58-8b5a6f2f27fso764133b3a.3
        for <linuxppc-dev@lists.ozlabs.org>; Fri, 04 Dec 2026 15:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796426567; x=1797031367; darn=lists.ozlabs.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
        b=UkVKihw6TV51RMVQs1lEY3AbzsZDKTzHZCYJcmshLtAdxAKYpSkqlgugrv4fXnrEqv
         CX2Q7/SEoa50iKlxI/o14GL3Pq56KeCFVFq9xUDsHMv1EVO9pgTkx1xrP2YaPK0rdgIe
         T6hhvDATwL61DWqms/40dj/rS0rDGg5uHr+J9HLpgPITfqhvRTEM8fyeXSo/Y0wbwtnV
         EEmR5c4SxEyHesPTywadrGSBBCumslzEpWG7PvA1dmD0v8WbR/SaLy8JDE7O+l0Oqq3P
         gQAP7iRYgvU8Xr4GQEjxQmIjDYqIgn9rETYAck9CBMuqveXCrKL+t7ttlWnr2qv+1hwI
         q/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796426567; x=1797031367;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=egEB4tqKAmYu1OVv3TLkXydv5XcabfSGoUbOmkXHZ48=;
        b=Ztm3ZlrA+mU+uo8wyrsdguoVBFA7Dj+ze2Pzb2pL56LVp5GmKiRY4Gim24pJac6CUg
         JyDaMgelXStcPdb50b+L9jOe+aImQlxLebpx1z4Q7iFg9DtHlGuTNJ54Q4VcwY1Gs0Di
         pstwQtBAfsSETfje21E/DkS75U6OmMRxwV78izWeA7VER5M4AMfyV/kXY2pCMxkN8AXa
         XjPWU11I9waVAgmLA0FrzC6P6JX5WN+CCR2fkaKB+TO/eXX7nV6RQWu9qgniTNq759NX
         2td7ARZWRv0JYrTHfQwXva04FY/3sDbLZoLW1p8PHn8Iq4UVv2Vdzd8Ka0EQLch9DVXT
         3psQ==
X-Forwarded-Encrypted: i=1; AL+hErGkYbzGMGLVb9Xt73Mi36aauPAby5K4IL1JDyZ21IqkUex0X8uHyqtElFqFl7qVzTfsiHZgx/D2So+zpxw=@lists.ozlabs.org
X-Gm-Message-State: AB4q+uGwHEtZrnVPtf9KL4FT0uC6cItlGyTWdBsFoCekPhZ8hT5OAfuQ
	yF2fGZVIgLHYH9ePR7HOWMGULsUKjpSMo27P+4j6xHlVdhcz9nfyIkV9a4QHly6htw==
X-Gm-Gg: AZFdTZf1Z9R3662iJOFkQaOtRrminkU/8gfwGieignkWPbA1F6aCWD4KDdvi6h8SAuP
	+tnE6OGph17rppMdAc/mceP1KSLh9L/02fc46yMjEPj1UpgXZyrK8tjE4RYsJc/rSimp05weUs2
	AebUN3nKuP/42HKTTgH05/5pGQNypDwZ3ZOCzvdlqOF+DztZrVoSy0k6BqphaNqJrkeFK2O8BqM
	HQVRJVgln8RcHPdTvbqB6zqgPRrTuObeq+IY6VyPgFFDRyytb+Je2sV/uKadOoUFans8nBxME4E
	eB8Vz/aVR62jPD/mJFmjGVFHGruFz4miifv5bRIuLGMB8vdLiln8InDQdlwAfi4H1xR2kdWOPl7
	uxYOpTJaT6imgngYhnwVOMb221KwNRYb0xv2rkihoSh5hQ4RMwRcRHArC9T+AioO4AVaIZeG7h0
	wJ35e88OnYNgBoLL3FitAzIp2T648qnQ+3KW73LBUy4Tc/WAOgHEvX++tXPTZCIDlpQ00j1W3vG
	qq7AmX9KNsLrlsTf1/iHhjTl4VRQJqM8XBP/O6kHo+Fvqw1xChkUg5Ubugrr207uTMLcqlF2PzO
	gq75UFpucAphNrk0ZIAJLu2Gn1IVMFHGS8P/pd4oEL/bY1M4zDNZQdY5Ck/1kf5JOeBbiI4m9Hn
	jyf/q5Jr68w==
X-Received: by 2002:a17:90b:2d81:b0:3b5:35eb:5ea4 with SMTP id 98e67ed59e1d1-3b5e06a6759mr2859429a91.55.1796426567083;
        Fri, 04 Dec 2026 15:22:47 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm651056a91.2.2026.12.04.15.22.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 15:22:45 -0800 (PST)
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
Date: Fri, 04 Dec 2026 15:22:45 -0800
Message-Id: <DNCC2J72O3PV.1QZM3C8BV4RFQ@google.com>
To: "Lukas Wunner" <lukas@wunner.de>, "David Matlack" <dmatlack@google.com>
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
X-Mailer: aerc 0.21.0
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-3-dmatlack@google.com> <axL-e_DkBm68Osg4@wunner.de>
In-Reply-To: <axL-e_DkBm68Osg4@wunner.de>
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri Dec 4, 2026 at 9:55 AM PST, Lukas Wunner wrote:
> On Fri, Nov 06, 2026 at 12:42:03AM +0000, David Matlack wrote:
>> The store holds capability registers only. The configuration space heade=
r
>> continues to be saved in pci_dev.saved_config_space, which is embedded i=
n
>> struct pci_dev so that saving it cannot fail.
>
> I'd prefer moving saved_config_space to the new store as well
> for consistency and simplicity.  As an optional optimization,
> the saved-caps library could skip the hweight and test_bit
> operations for the lowest 16 dwords.

Agreed, I'll do both in v3 (more details in my reply to your other email
on this patch).
>
>> +/*
>> + * Return the slot holding the value saved for the DWORD containing @of=
f, or
>> + * NULL if there is nowhere to save it. Reservations that do not fit in=
 the
>> + * device's configuration space and a failure to allocate the values we=
re
>> + * reported during setup, so return NULL quietly for those. Reaching an=
y other
>> + * register that was not reserved is a kernel bug.
>> + */
>> +static u32 *pci_saved_cap_slot(struct pci_dev *dev, unsigned int off)
>
> Documentation should be kerneldoc-formatted so that it's recognized
> by cross referencers such as elixir.

Will do.

> The "slot" terminology is a little unfortunate as it sounds as if
> there's a connection with struct pci_slot.=20

Yes, good point. I'll swap "slot" with "ptr" in the next version.

>> +/**
>> + * pci_write_saved_cap_word - change the saved value of a 16-bit regist=
er
>> + * @dev: the PCI device
>> + * @off: offset of the register in configuration space
>> + * @val: value to save
>> + */
>> +void pci_write_saved_cap_word(struct pci_dev *dev, unsigned int off, u1=
6 val)
>
> Another naming issue:  "write" sounds like something is written to
> config space.  You're actually updating the saved config store.
>
> Same for pci_read_saved_cap_word().  Maybe "store" / "retrieve"?

How about get/set?

I'd like to avoid "retrieve" since patch 17 already uses it for Live
Update, where it means something else
(pci_liveupdate_retrieve_saved_state()).

> Aside from the issues mentioned, this looks pretty good!

Thanks for the review!

